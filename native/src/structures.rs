//! Cuberite `.cubeset` prefab loader and single-piece placement.
//!
//! The vendored files are Apache-2.0 data from Cuberite commit 7fd3fa5c. Their
//! exported Lua tables are parsed with a deliberately small reader: only the
//! subset used by GalExport (maps, arrays, strings, numbers and `--` comments)
//! is supported. Blocks are converted into the same numeric 1.12.2 state ids
//! used by `megacraft-worldgen`.

use std::collections::BTreeMap;

use crate::save::WorldChunk;

const PREFABS: [(&str, &str); 14] = [
    ("NetherFort", include_str!("../vendor/cuberite/Prefabs/PieceStructures/NetherFort.cubeset")),
    ("RainbowRoad", include_str!("../vendor/cuberite/Prefabs/PieceStructures/RainbowRoad.cubeset")),
    ("TestRails", include_str!("../vendor/cuberite/Prefabs/PieceStructures/TestRails.cubeset")),
    ("TreePaths", include_str!("../vendor/cuberite/Prefabs/PieceStructures/TreePaths.cubeset")),
    ("UnderwaterBase", include_str!("../vendor/cuberite/Prefabs/PieceStructures/UnderwaterBase.cubeset")),
    ("DesertPyramid", include_str!("../vendor/cuberite/Prefabs/SinglePieceStructures/DesertPyramid.cubeset")),
    ("DesertWell", include_str!("../vendor/cuberite/Prefabs/SinglePieceStructures/DesertWell.cubeset")),
    ("JungleTemple", include_str!("../vendor/cuberite/Prefabs/SinglePieceStructures/JungleTemple.cubeset")),
    ("WitchHut", include_str!("../vendor/cuberite/Prefabs/SinglePieceStructures/WitchHut.cubeset")),
    ("AlchemistVillage", include_str!("../vendor/cuberite/Prefabs/Villages/AlchemistVillage.cubeset")),
    ("JapaneseVillage", include_str!("../vendor/cuberite/Prefabs/Villages/JapaneseVillage.cubeset")),
    ("PlainsVillage", include_str!("../vendor/cuberite/Prefabs/Villages/PlainsVillage.cubeset")),
    ("SandFlatRoofVillage", include_str!("../vendor/cuberite/Prefabs/Villages/SandFlatRoofVillage.cubeset")),
    ("SandVillage", include_str!("../vendor/cuberite/Prefabs/Villages/SandVillage.cubeset")),
];

#[derive(Clone, Debug, PartialEq)]
enum Value {
    String(String),
    Number(f64),
    Bool(bool),
    Array(Vec<Value>),
    Map(BTreeMap<String, Value>),
}

impl Value {
    fn map(&self) -> Option<&BTreeMap<String, Value>> {
        match self {
            Value::Map(map) => Some(map),
            _ => None,
        }
    }

    fn array(&self) -> Option<&[Value]> {
        match self {
            Value::Array(items) => Some(items),
            _ => None,
        }
    }

    fn string(&self) -> Option<&str> {
        match self {
            Value::String(text) => Some(text),
            _ => None,
        }
    }

    fn number(&self) -> Option<f64> {
        match self {
            Value::Number(number) => Some(*number),
            _ => None,
        }
    }

    fn get(&self, key: &str) -> Option<&Value> {
        self.map()?.get(key)
    }
}

struct Parser<'a> {
    bytes: &'a [u8],
    pos: usize,
}

impl<'a> Parser<'a> {
    fn new(text: &'a str) -> Self {
        Self { bytes: text.as_bytes(), pos: 0 }
    }

    fn skip(&mut self) {
        loop {
            while self.bytes.get(self.pos).is_some_and(u8::is_ascii_whitespace) {
                self.pos += 1;
            }
            if self.bytes.get(self.pos..self.pos + 2) == Some(b"--") {
                while self.pos < self.bytes.len() && self.bytes[self.pos] != b'\n' {
                    self.pos += 1;
                }
                continue;
            }
            break;
        }
    }

    fn take(&mut self, byte: u8) -> Result<(), String> {
        self.skip();
        if self.bytes.get(self.pos) == Some(&byte) {
            self.pos += 1;
            Ok(())
        } else {
            Err(format!("expected {:?} at byte {}", byte as char, self.pos))
        }
    }

    fn parse(mut self) -> Result<Value, String> {
        // GalExport writes `Cubeset = { ... }` at the top level.
        self.skip();
        let start = self.pos;
        while self
            .bytes
            .get(self.pos)
            .is_some_and(|b| b.is_ascii_alphanumeric() || *b == b'_')
        {
            self.pos += 1;
        }
        if self.bytes.get(start..self.pos) == Some(b"Cubeset") {
            self.skip();
            self.take(b'=')?;
        } else {
            self.pos = start;
        }
        let value = self.value()?;
        self.skip();
        if self.pos != self.bytes.len() {
            return Err(format!("trailing cubeset data at byte {}", self.pos));
        }
        Ok(value)
    }

    fn value(&mut self) -> Result<Value, String> {
        self.skip();
        match self.bytes.get(self.pos) {
            Some(b'{') => self.table(),
            Some(b'"') => Ok(Value::String(self.string()?)),
            Some(b'-' | b'0'..=b'9') => Ok(Value::Number(self.number()?)),
            Some(b't') if self.bytes.get(self.pos..self.pos + 4) == Some(b"true") => {
                self.pos += 4;
                Ok(Value::Bool(true))
            }
            Some(b'f') if self.bytes.get(self.pos..self.pos + 5) == Some(b"false") => {
                self.pos += 5;
                Ok(Value::Bool(false))
            }
            other => Err(format!("unexpected cubeset byte {:?} at {}", other, self.pos)),
        }
    }

    fn table(&mut self) -> Result<Value, String> {
        self.take(b'{')?;
        let mut map = BTreeMap::new();
        let mut array = Vec::new();
        loop {
            self.skip();
            if self.bytes.get(self.pos) == Some(&b'}') {
                self.pos += 1;
                break;
            }
            let key = if self.bytes.get(self.pos) == Some(&b'[') {
                self.pos += 1;
                self.skip();
                let key = self.string()?;
                self.skip();
                self.take(b']')?;
                self.skip();
                self.take(b'=')?;
                Some(key)
            } else {
                let start = self.pos;
                while self
                    .bytes
                    .get(self.pos)
                    .is_some_and(|b| b.is_ascii_alphanumeric() || *b == b'_')
                {
                    self.pos += 1;
                }
                let candidate = self.bytes.get(start..self.pos).and_then(|b| std::str::from_utf8(b).ok());
                self.skip();
                if self.bytes.get(self.pos) == Some(&b'=') {
                    self.pos += 1;
                    candidate.map(str::to_owned)
                } else {
                    self.pos = start;
                    None
                }
            };
            let value = self.value()?;
            if let Some(key) = key {
                map.insert(key, value);
            } else {
                array.push(value);
            }
            self.skip();
            match self.bytes.get(self.pos) {
                Some(b',') => self.pos += 1,
                Some(b'}') => {
                    self.pos += 1;
                    break;
                }
                _ => return Err(format!("expected ',' or '}}' at byte {}", self.pos)),
            }
        }
        if map.is_empty() {
            Ok(Value::Array(array))
        } else if array.is_empty() {
            Ok(Value::Map(map))
        } else {
            Err("cubeset table mixes array and map entries".to_owned())
        }
    }

    fn string(&mut self) -> Result<String, String> {
        self.take(b'"')?;
        let mut out = Vec::new();
        while let Some(&byte) = self.bytes.get(self.pos) {
            self.pos += 1;
            match byte {
                b'"' => return String::from_utf8(out).map_err(|e| e.to_string()),
                b'\\' => {
                    let escape = *self.bytes.get(self.pos).ok_or("bad cubeset escape")?;
                    self.pos += 1;
                    out.push(match escape {
                        b'n' => b'\n',
                        b'r' => b'\r',
                        b't' => b'\t',
                        b'"' => b'"',
                        b'\\' => b'\\',
                        other => other,
                    });
                }
                other => out.push(other),
            }
        }
        Err("unterminated cubeset string".to_owned())
    }

    fn number(&mut self) -> Result<f64, String> {
        let start = self.pos;
        while let Some(byte) = self.bytes.get(self.pos) {
            if byte.is_ascii_digit() || matches!(byte, b'-' | b'+' | b'.' | b'e' | b'E') {
                self.pos += 1;
            } else {
                break;
            }
        }
        let text = std::str::from_utf8(&self.bytes[start..self.pos]).map_err(|e| e.to_string())?;
        text.parse::<f64>().map_err(|e| format!("bad cubeset number {text}: {e}"))
    }
}

#[derive(Clone, Debug, PartialEq)]
pub struct Structure {
    pub group: String,
    pub name: String,
    pub width: usize,
    pub height: usize,
    pub depth: usize,
    pub blocks: Vec<u16>,
    pub biomes: Vec<String>,
    pub weight: u32,
    pub rotations: u8,
    pub vertical_strategy: String,
}

impl Structure {
    pub fn get(&self, x: usize, y: usize, z: usize) -> u16 {
        if x >= self.width || y >= self.height || z >= self.depth {
            return 0;
        }
        self.blocks[y * self.width * self.depth + z * self.width + x]
    }

    pub fn matches_biome(&self, id: u8) -> bool {
        let keyword = match id {
            0 | 10 | 24 => "ocean",
            1 => "plains",
            2 | 17 => "desert",
            3 | 20 => "hills",
            4 | 5 | 29 => "forest",
            6 => "swamp",
            16 | 25 | 26 => "beach",
            21 | 22 | 23 => "jungle",
            _ => return false,
        };
        self.biomes.iter().any(|name| name.to_ascii_lowercase().contains(keyword))
    }
}

fn block_definitions(piece: &Value) -> BTreeMap<char, u16> {
    let mut out = BTreeMap::new();
    let Some(defs) = piece.get("BlockDefinitions").and_then(Value::array) else {
        return out;
    };
    for def in defs {
        let Some(text) = def.string() else {
            continue;
        };
        let mut fields = text.split(':').map(str::trim).filter(|s| !s.is_empty());
        let Some(character) = fields.next().and_then(|s| s.chars().next()) else {
            continue;
        };
        let id = fields.next().and_then(|s| s.parse::<u16>().ok()).unwrap_or(0);
        let data = fields.next().and_then(|s| s.parse::<u16>().ok()).unwrap_or(0);
        out.insert(character, megacraft_worldgen::blocks::state(id, data));
    }
    out
}

fn parse_group(group: &str, text: &str) -> Result<Vec<Structure>, String> {
    let root = Parser::new(text).parse()?;
    let pieces = root.get("Pieces").and_then(Value::array).ok_or("cubeset has no Pieces")?;
    let mut out = Vec::new();
    for piece in pieces {
        let name = piece
            .get("OriginData")
            .and_then(|v| v.get("Name"))
            .and_then(Value::string)
            .unwrap_or(group)
            .to_owned();
        let size = piece.get("Size").ok_or("piece has no Size")?;
        let width = size.get("x").and_then(Value::number).unwrap_or(0.0) as usize;
        let height = size.get("y").and_then(Value::number).unwrap_or(0.0) as usize;
        let depth = size.get("z").and_then(Value::number).unwrap_or(0.0) as usize;
        if width == 0 || height == 0 || depth == 0 || width > 64 || height > 256 || depth > 64 {
            continue;
        }
        let definitions = block_definitions(piece);
        let rows: Vec<&str> = piece
            .get("BlockData")
            .and_then(Value::array)
            .into_iter()
            .flatten()
            .filter_map(Value::string)
            .collect();
        let mut blocks = vec![0u16; width * height * depth];
        for (index, row) in rows.iter().take(height * depth).enumerate() {
            let y = index / depth;
            let z = index % depth;
            for (x, character) in row.chars().take(width).enumerate() {
                blocks[y * width * depth + z * width + x] =
                    definitions.get(&character).copied().unwrap_or(0);
            }
        }
        let metadata = piece.get("Metadata");
        let weight = metadata
            .and_then(|v| v.get("DefaultWeight"))
            .and_then(Value::string)
            .and_then(|s| s.parse::<u32>().ok())
            .unwrap_or(0);
        let rotations = metadata
            .and_then(|v| v.get("AllowedRotations"))
            .and_then(Value::string)
            .and_then(|s| s.parse::<u8>().ok())
            .unwrap_or(0);
        let vertical_strategy = metadata
            .and_then(|v| v.get("VerticalStrategy"))
            .and_then(Value::string)
            .unwrap_or("")
            .to_owned();
        let biomes = root
            .get("Metadata")
            .and_then(|v| v.get("AllowedBiomes"))
            .and_then(Value::string)
            .unwrap_or("")
            .split(',')
            .map(str::trim)
            .filter(|s| !s.is_empty())
            .map(str::to_owned)
            .collect();
        out.push(Structure {
            group: group.to_owned(),
            name,
            width,
            height,
            depth,
            blocks,
            biomes,
            weight,
            rotations,
            vertical_strategy,
        });
    }
    Ok(out)
}

static CACHE: std::sync::OnceLock<Vec<Structure>> = std::sync::OnceLock::new();

pub fn all_structures() -> &'static [Structure] {
    CACHE.get_or_init(|| {
        let mut out = Vec::new();
        for &(group, text) in &PREFABS {
            match parse_group(group, text) {
                Ok(mut pieces) => out.append(&mut pieces),
                Err(error) => eprintln!("prefabs: {group}: {error}"),
            }
        }
        out
    })
}

/// Overwrite non-air blocks from `structure` at `origin`, returning the count.
pub fn place_structure(
    chunk: &mut WorldChunk,
    structure: &Structure,
    origin_x: i32,
    origin_y: i32,
    origin_z: i32,
) -> usize {
    let mut placed = 0;
    for y in 0..structure.height {
        for z in 0..structure.depth {
            for x in 0..structure.width {
                let state = structure.get(x, y, z);
                if state == 0 {
                    continue;
                }
                chunk.set_block(origin_x + x as i32, origin_y + y as i32, origin_z + z as i32, state);
                placed += 1;
            }
        }
    }
    placed
}

/// Deterministically add one small prefab to a freshly generated chunk.
pub fn decorate_chunk(chunk: &mut WorldChunk, seed: i64) -> usize {
    let biome = chunk.biomes[8 * 16 + 8];
    let mut candidates: Vec<&Structure> = all_structures()
        .iter()
        .filter(|structure| structure.matches_biome(biome) && structure.width <= 9 && structure.depth <= 9)
        .collect();
    if candidates.is_empty() {
        return 0;
    }
    candidates.sort_by(|a, b| a.name.cmp(&b.name));
    let mix = (seed as u64)
        .wrapping_mul(6364136223846793005)
        .wrapping_add((chunk.x as u64) << 32)
        .wrapping_add(chunk.z as u64 * 1442695040888963407);
    let structure = candidates[(mix >> 33) as usize % candidates.len()];
    let local_x = 8usize;
    let local_z = 8usize;
    let ground = chunk.height_map[local_z * 16 + local_x].clamp(1, 256 - structure.height as i32);
    place_structure(
        chunk,
        structure,
        chunk.x * 16 + local_x as i32,
        ground,
        chunk.z * 16 + local_z as i32,
    )
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_all_vendored_cubesets() {
        let structures = all_structures();
        assert_eq!(structures.len(), 191, "all exported pieces should parse");
        let well = structures.iter().find(|s| s.name == "DesertWell").expect("DesertWell");
        assert_eq!((well.width, well.height, well.depth), (5, 6, 5));
        assert_eq!(well.get(0, 0, 0), megacraft_worldgen::blocks::state(24, 0));
        assert_eq!(well.get(2, 2, 2), 0); // '.' air
    }

    #[test]
    fn places_structure_into_chunk() {
        let mut chunk = WorldChunk::new(0, 0);
        let well = all_structures().iter().find(|s| s.name == "DesertWell").unwrap();
        let placed = place_structure(&mut chunk, &well, 4, 60, 4);
        assert!(placed > 100);
        assert_eq!(chunk.get_block(4, 60, 4), megacraft_worldgen::blocks::state(24, 0));
        assert_eq!(chunk.get_block(6, 62, 6), 0);
    }

    #[test]
    fn decoration_is_deterministic() {
        let mut a = WorldChunk::from_generated_with_seed(megacraft_worldgen::ChunkGenerator::new(403).generate(0, 0), 403);
        let mut b = WorldChunk::from_generated_with_seed(megacraft_worldgen::ChunkGenerator::new(403).generate(0, 0), 403);
        assert_eq!(decorate_chunk(&mut a, 403), decorate_chunk(&mut b, 403));
        assert_eq!(a.states, b.states);
    }
}
