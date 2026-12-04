//! Anvil/NBT save layer for the numeric Java 1.8–1.12.2 format.
//!
//! The original library reports `Anvil: supported numeric sections from
//! Java1.8-1.12.2 only` and looks for `/region/`, `/level.dat`, `/level.json`
//! and `/player.json`. This module implements the wire format clean-room:
//! generic NBT, region sectors with zlib/gzip chunks, conversion to/from the
//! vendored mc-rs chunk layout, and JSON world metadata.
//!
//! Existing files are preserved as generic NBT trees, so unknown MegaCraft
//! tags (`MegaCraftPalette`, `MegaCraftMetadata`, ...) survive a read/write
//! round trip even though this implementation does not interpret them.

#![allow(dead_code)] // save slice still being connected to the Lua/renderer surface

use std::collections::BTreeMap;
use std::fmt;
use std::fs;
use std::io;
use std::path::{Path, PathBuf};
use std::sync::atomic::{AtomicBool, AtomicI64, Ordering};
use std::time::{SystemTime, UNIX_EPOCH};

use megacraft_worldgen::blocks;
use megacraft_worldgen::populate::world::Section;
use megacraft_worldgen::populate::PopChunk;
use megacraft_worldgen::{Chunk, ChunkGenerator};

#[cfg(test)]
pub static WORLD_TEST_LOCK: std::sync::Mutex<()> = std::sync::Mutex::new(());

use crate::json::Json;

const SECTOR: usize = 4096;
const HEADER: usize = SECTOR * 2;
const REGION_CHUNKS: usize = 32 * 32;
const MAX_NBT: usize = 32 * 1024 * 1024;

#[derive(Debug)]
pub enum SaveError {
    Io(io::Error),
    Format(String),
    Compression(String),
}

impl fmt::Display for SaveError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        match self {
            SaveError::Io(error) => write!(f, "save I/O error: {error}"),
            SaveError::Format(message) => write!(f, "invalid save data: {message}"),
            SaveError::Compression(message) => write!(f, "chunk compression failed: {message}"),
        }
    }
}

impl std::error::Error for SaveError {}

impl From<io::Error> for SaveError {
    fn from(error: io::Error) -> Self {
        SaveError::Io(error)
    }
}

// ---------------------------------------------------------------------------
// NBT
// ---------------------------------------------------------------------------

#[derive(Debug, Clone, PartialEq)]
pub enum Nbt {
    End,
    Byte(i8),
    Short(i16),
    Int(i32),
    Long(i64),
    Float(f32),
    Double(f64),
    ByteArray(Vec<i8>),
    String(String),
    List(Vec<Nbt>),
    Compound(BTreeMap<String, Nbt>),
    IntArray(Vec<i32>),
    LongArray(Vec<i64>),
}

impl Nbt {
    fn type_id(&self) -> u8 {
        match self {
            Nbt::End => 0,
            Nbt::Byte(_) => 1,
            Nbt::Short(_) => 2,
            Nbt::Int(_) => 3,
            Nbt::Long(_) => 4,
            Nbt::Float(_) => 5,
            Nbt::Double(_) => 6,
            Nbt::ByteArray(_) => 7,
            Nbt::String(_) => 8,
            Nbt::List(_) => 9,
            Nbt::Compound(_) => 10,
            Nbt::IntArray(_) => 11,
            Nbt::LongArray(_) => 12,
        }
    }

    pub fn get(&self, key: &str) -> Option<&Nbt> {
        match self {
            Nbt::Compound(map) => map.get(key),
            _ => None,
        }
    }

    pub fn as_i32(&self) -> Option<i32> {
        match self {
            Nbt::Int(value) => Some(*value),
            _ => None,
        }
    }

    pub fn as_i64(&self) -> Option<i64> {
        match self {
            Nbt::Long(value) => Some(*value),
            Nbt::Int(value) => Some(*value as i64),
            _ => None,
        }
    }

    pub fn as_str(&self) -> Option<&str> {
        match self {
            Nbt::String(text) => Some(text),
            _ => None,
        }
    }

    pub fn as_bytes(&self) -> Option<&[i8]> {
        match self {
            Nbt::ByteArray(bytes) => Some(bytes),
            _ => None,
        }
    }

    pub fn as_ints(&self) -> Option<&[i32]> {
        match self {
            Nbt::IntArray(values) => Some(values),
            _ => None,
        }
    }

    pub fn as_list(&self) -> Option<&[Nbt]> {
        match self {
            Nbt::List(values) => Some(values),
            _ => None,
        }
    }

    pub fn as_compound(&self) -> Option<&BTreeMap<String, Nbt>> {
        match self {
            Nbt::Compound(map) => Some(map),
            _ => None,
        }
    }
}

/// Block-entity payloads parsed from Chunk Data NBT. They remain generic trees
/// so unknown MegaCraft tags survive; Lua reads them through `nbt_to_json`.
static BLOCK_ENTITIES: std::sync::Mutex<BTreeMap<(i32, i32, i32), Nbt>> =
    std::sync::Mutex::new(BTreeMap::new());

pub fn set_block_entity(x: i32, y: i32, z: i32, value: Nbt) -> Option<Nbt> {
    BLOCK_ENTITIES
        .lock()
        .ok()
        .and_then(|mut entities| entities.insert((x, y, z), value))
}

pub fn block_entity(x: i32, y: i32, z: i32) -> Option<Nbt> {
    BLOCK_ENTITIES.lock().ok()?.get(&(x, y, z)).cloned()
}

pub fn remove_block_entity(x: i32, y: i32, z: i32) -> Option<Nbt> {
    BLOCK_ENTITIES.lock().ok()?.remove(&(x, y, z))
}

pub fn clear_block_entities() {
    if let Ok(mut entities) = BLOCK_ENTITIES.lock() {
        entities.clear();
    }
}

/// Drop tile entities belonging to one unloaded chunk column.
pub fn clear_block_entities_in_chunk(chunk_x: i32, chunk_z: i32) {
    if let Ok(mut entities) = BLOCK_ENTITIES.lock() {
        entities.retain(|(x, _, z), _| {
            x.div_euclid(16) != chunk_x || z.div_euclid(16) != chunk_z
        });
    }
}

/// Convert a generic NBT tree to the JSON shape used by the Lua API. Arrays of
/// numbers and nested compounds keep their structure; longs lose precision
/// beyond 2^53, which is acceptable for the 32-bit coordinates/items used here.
pub fn nbt_to_json(value: &Nbt) -> Json {
    match value {
        Nbt::End => Json::Null,
        Nbt::Byte(number) => Json::Number(*number as f64),
        Nbt::Short(number) => Json::Number(*number as f64),
        Nbt::Int(number) => Json::Number(*number as f64),
        Nbt::Long(number) => Json::Number(*number as f64),
        Nbt::Float(number) => Json::Number(*number as f64),
        Nbt::Double(number) => Json::Number(*number),
        Nbt::String(text) => Json::String(text.clone()),
        Nbt::ByteArray(bytes) => Json::Array(bytes.iter().map(|byte| Json::Number(*byte as f64)).collect()),
        Nbt::IntArray(values) => Json::Array(values.iter().map(|value| Json::Number(*value as f64)).collect()),
        Nbt::LongArray(values) => Json::Array(values.iter().map(|value| Json::Number(*value as f64)).collect()),
        Nbt::List(values) => Json::Array(values.iter().map(nbt_to_json).collect()),
        Nbt::Compound(map) => Json::Object(
            map.iter().map(|(key, value)| (key.clone(), nbt_to_json(value))).collect(),
        ),
    }
}

fn be_i16(data: &[u8]) -> i16 {
    i16::from_be_bytes([data[0], data[1]])
}

fn be_i32(data: &[u8]) -> i32 {
    i32::from_be_bytes([data[0], data[1], data[2], data[3]])
}

fn be_i64(data: &[u8]) -> i64 {
    i64::from_be_bytes([
        data[0], data[1], data[2], data[3], data[4], data[5], data[6], data[7],
    ])
}

struct NbtReader<'a> {
    data: &'a [u8],
    pos: usize,
}

impl<'a> NbtReader<'a> {
    fn take(&mut self, count: usize) -> Result<&'a [u8], SaveError> {
        let end = self
            .pos
            .checked_add(count)
            .ok_or_else(|| SaveError::Format("length overflow".to_owned()))?;
        let slice = self
            .data
            .get(self.pos..end)
            .ok_or_else(|| SaveError::Format("truncated NBT".to_owned()))?;
        self.pos = end;
        Ok(slice)
    }

    fn string(&mut self) -> Result<String, SaveError> {
        let length = be_i16(self.take(2)?) as usize;
        let bytes = self.take(length)?;
        Ok(String::from_utf8_lossy(bytes).into_owned())
    }

    fn value(&mut self, tag: u8, depth: usize) -> Result<Nbt, SaveError> {
        if depth > 32 {
            return Err(SaveError::Format("NBT nesting too deep".to_owned()));
        }
        Ok(match tag {
            0 => Nbt::End,
            1 => Nbt::Byte(self.take(1)?[0] as i8),
            2 => Nbt::Short(be_i16(self.take(2)?)),
            3 => Nbt::Int(be_i32(self.take(4)?)),
            4 => Nbt::Long(be_i64(self.take(8)?)),
            5 => Nbt::Float(f32::from_bits(u32::from_be_bytes(self.take(4)?.try_into().unwrap()))),
            6 => Nbt::Double(f64::from_bits(u64::from_be_bytes(self.take(8)?.try_into().unwrap()))),
            7 => {
                let length = be_i32(self.take(4)?) as usize;
                Nbt::ByteArray(self.take(length)?.iter().map(|&b| b as i8).collect())
            }
            8 => Nbt::String(self.string()?),
            9 => {
                let element = self.take(1)?[0];
                let length = be_i32(self.take(4)?) as usize;
                if element == 0 && length > 0 {
                    return Err(SaveError::Format("NBT list has no element type".to_owned()));
                }
                let mut values = Vec::with_capacity(length.min(4096));
                for _ in 0..length {
                    values.push(self.value(element, depth + 1)?);
                }
                Nbt::List(values)
            }
            10 => {
                let mut map = BTreeMap::new();
                loop {
                    // TAG_End terminates a compound and has no name payload.
                    let tag = self.take(1)?[0];
                    if tag == 0 {
                        break;
                    }
                    let name = self.string()?;
                    let value = self.value(tag, depth + 1)?;
                    map.insert(name, value);
                }
                Nbt::Compound(map)
            }
            11 => {
                let length = be_i32(self.take(4)?) as usize;
                let bytes = self.take(length.checked_mul(4).unwrap_or(usize::MAX))?;
                Nbt::IntArray(bytes.chunks_exact(4).map(be_i32).collect())
            }
            12 => {
                let length = be_i32(self.take(4)?) as usize;
                let bytes = self.take(length.checked_mul(8).unwrap_or(usize::MAX))?;
                Nbt::LongArray(bytes.chunks_exact(8).map(be_i64).collect())
            }
            other => return Err(SaveError::Format(format!("unknown NBT tag {other}"))),
        })
    }
}

pub fn parse_nbt(data: &[u8]) -> Result<Nbt, SaveError> {
    parse_nbt_with_consumed(data).map(|(value, _)| value)
}

/// Parse a named NBT root and return how many bytes were consumed. This is
/// used by Bedrock chunk payloads that append tile entities after block data.
pub fn parse_nbt_with_consumed(data: &[u8]) -> Result<(Nbt, usize), SaveError> {
    let mut reader = NbtReader { data, pos: 0 };
    let tag = reader.take(1)?[0];
    let _name = reader.string()?;
    let value = reader.value(tag, 0)?;
    Ok((value, reader.pos))
}

fn write_string(out: &mut Vec<u8>, text: &str) {
    let bytes = text.as_bytes();
    out.extend_from_slice(&(bytes.len() as i16).to_be_bytes());
    out.extend_from_slice(bytes);
}

fn write_payload(out: &mut Vec<u8>, value: &Nbt) {
    match value {
        Nbt::End => {}
        Nbt::Byte(number) => out.push(*number as u8),
        Nbt::Short(number) => out.extend_from_slice(&number.to_be_bytes()),
        Nbt::Int(number) => out.extend_from_slice(&number.to_be_bytes()),
        Nbt::Long(number) => out.extend_from_slice(&number.to_be_bytes()),
        Nbt::Float(number) => out.extend_from_slice(&number.to_bits().to_be_bytes()),
        Nbt::Double(number) => out.extend_from_slice(&number.to_bits().to_be_bytes()),
        Nbt::ByteArray(bytes) => {
            out.extend_from_slice(&(bytes.len() as i32).to_be_bytes());
            out.extend(bytes.iter().map(|&byte| byte as u8));
        }
        Nbt::String(text) => write_string(out, text),
        Nbt::List(values) => {
            // List elements are unnamed and share one element type byte.
            out.push(values.first().map(Nbt::type_id).unwrap_or(0));
            out.extend_from_slice(&(values.len() as i32).to_be_bytes());
            for item in values {
                write_payload(out, item);
            }
        }
        Nbt::Compound(map) => {
            for (name, item) in map {
                write_named(out, name, item);
            }
            out.push(0); // TAG_End
        }
        Nbt::IntArray(values) => {
            out.extend_from_slice(&(values.len() as i32).to_be_bytes());
            for value in values {
                out.extend_from_slice(&value.to_be_bytes());
            }
        }
        Nbt::LongArray(values) => {
            out.extend_from_slice(&(values.len() as i32).to_be_bytes());
            for value in values {
                out.extend_from_slice(&value.to_be_bytes());
            }
        }
    }
}

fn write_named(out: &mut Vec<u8>, name: &str, value: &Nbt) {
    out.push(value.type_id());
    write_string(out, name);
    write_payload(out, value);
}

pub fn write_nbt(root_name: &str, value: &Nbt) -> Vec<u8> {
    let mut out = Vec::new();
    write_named(&mut out, root_name, value);
    out
}

// ---------------------------------------------------------------------------
// Chunk NBT conversion
// ---------------------------------------------------------------------------

pub const CHUNK_SIZE: usize = 16;
pub const WORLD_HEIGHT: usize = 256;

fn generated_chunk(seed: i64, x: i32, z: i32) -> Chunk {
    ChunkGenerator::new(seed).generate(x, z)
}

/// Full-column index: section in the high bits, then local `y`, `z`, `x`.
/// The vendored generator stores sixteen 16³ sections back-to-back, so masking
/// out `y >> 4` would alias every vertical section onto section zero.
pub const fn block_index(x: i32, y: i32, z: i32) -> usize {
    (((y >> 4) << 12) | ((y & 15) << 8) | ((z & 15) << 4) | (x & 15)) as usize
}

/// Pack numeric block id/meta into the 1.12-style state used by the rebuild.
pub const fn state_from_parts(id: u16, data: u16) -> u16 {
    blocks::state(id & 0x0fff, data & 0x0f)
}

#[derive(Debug, Clone, PartialEq)]
pub struct WorldChunk {
    pub x: i32,
    pub z: i32,
    pub states: Vec<u16>,
    pub sky_light: Vec<u8>,
    pub block_light: Vec<u8>,
    pub biomes: [u8; 256],
    pub height_map: [i32; 256],
}

impl WorldChunk {
    pub fn new(x: i32, z: i32) -> Self {
        Self {
            x,
            z,
            states: vec![0; CHUNK_SIZE * CHUNK_SIZE * WORLD_HEIGHT],
            sky_light: vec![0; CHUNK_SIZE * CHUNK_SIZE * WORLD_HEIGHT],
            block_light: vec![0; CHUNK_SIZE * CHUNK_SIZE * WORLD_HEIGHT],
            biomes: [0; 256],
            height_map: [0; 256],
        }
    }

    pub fn from_generated(chunk: Chunk) -> Self {
        Self::from_generated_with_seed(chunk, 403)
    }

    pub fn from_generated_with_seed(chunk: Chunk, seed: i64) -> Self {
        let pop = PopChunk::from_generated(chunk);
        let mut out = Self::from_pop(&pop);
        crate::structures::decorate_chunk(&mut out, seed);
        out
    }

    pub fn from_pop(pop: &PopChunk) -> Self {
        let mut out = Self::new(pop.x, pop.z);
        for (section, storage) in pop.sections.iter().enumerate() {
            if let Some(storage) = storage {
                let base = section * 4096;
                out.states[base..base + 4096].copy_from_slice(&storage.blocks);
                out.sky_light[base..base + 4096].copy_from_slice(&storage.sky);
            }
        }
        out.biomes = pop.biomes;
        out.height_map = pop.height_map;
        out
    }

    /// Apply this chunk back into the vendored population representation.
    pub fn apply_to_pop(&self, pop: &mut PopChunk) {
        pop.x = self.x;
        pop.z = self.z;
        pop.biomes = self.biomes;
        pop.height_map = self.height_map;
        pop.height_map_minimum = *self.height_map.iter().min().unwrap_or(&0);
        for section in 0..16 {
            let base = section * 4096;
            let empty = self.states[base..base + 4096].iter().all(|&s| s == 0)
                && self.sky_light[base..base + 4096].iter().all(|&s| s == 0);
            if empty {
                pop.sections[section] = None;
                continue;
            }
            let storage = pop.sections[section].get_or_insert_with(|| {
                Box::new(Section { blocks: [0; 4096], sky: [0; 4096] })
            });
            storage.blocks.copy_from_slice(&self.states[base..base + 4096]);
            storage.sky.copy_from_slice(&self.sky_light[base..base + 4096]);
        }
    }

    pub fn get_block(&self, x: i32, y: i32, z: i32) -> u16 {
        if !(0..WORLD_HEIGHT as i32).contains(&y) {
            return 0;
        }
        self.states[block_index(x, y, z)]
    }

    /// Sky and block light at a chunk-local coordinate. Out-of-range columns
    /// are wrapped by `block_index`; above/below the world is full sky.
    pub fn light_at(&self, x: i32, y: i32, z: i32) -> (u8, u8) {
        if !(0..WORLD_HEIGHT as i32).contains(&y) {
            return (15, 0);
        }
        let index = block_index(x, y, z);
        (self.sky_light[index], self.block_light[index])
    }

    pub fn set_block(&mut self, x: i32, y: i32, z: i32, state: u16) {
        if (0..WORLD_HEIGHT as i32).contains(&y) {
            self.states[block_index(x, y, z)] = state;
        }
    }

    pub fn set_block_parts(&mut self, x: i32, y: i32, z: i32, id: u16, data: u16) {
        self.set_block(x, y, z, state_from_parts(id, data));
    }

    pub fn block_parts(&self, x: i32, y: i32, z: i32) -> (u16, u16) {
        let state = self.get_block(x, y, z);
        (blocks::block_of(state), state & 0x0f)
    }

    pub fn to_nbt(&self) -> Nbt {
        let mut level = BTreeMap::new();
        level.insert("xPos".to_owned(), Nbt::Int(self.x));
        level.insert("zPos".to_owned(), Nbt::Int(self.z));
        level.insert("LastUpdate".to_owned(), Nbt::Long(now_seconds()));
        level.insert("TerrainPopulated".to_owned(), Nbt::Byte(1));
        level.insert("generatorName".to_owned(), Nbt::String("MegaCraftBlocks16".to_owned()));
        level.insert("generatorVersion".to_owned(), Nbt::Int(16));

        let mut sections = Vec::new();
        for section in 0..16 {
            let base = section * 4096;
            if self.states[base..base + 4096].iter().all(|&state| state == 0) {
                continue;
            }
            let mut blocks = Vec::with_capacity(4096);
            let mut data = vec![0i8; 2048];
            let mut sky = vec![0i8; 2048];
            let mut block_light = vec![0i8; 2048];
            for (index, &state) in self.states[base..base + 4096].iter().enumerate() {
                blocks.push(state as i8);
                let nibble = (state >> 4) as u8 & 0x0f;
                set_nibble(&mut data, index, nibble);
                set_nibble(&mut sky, index, self.sky_light[base + index] & 0x0f);
                set_nibble(&mut block_light, index, self.block_light[base + index] & 0x0f);
            }
            let mut tag = BTreeMap::new();
            tag.insert("Y".to_owned(), Nbt::Byte(section as i8));
            tag.insert("Blocks".to_owned(), Nbt::ByteArray(blocks));
            tag.insert("Data".to_owned(), Nbt::ByteArray(data));
            tag.insert("Skylight".to_owned(), Nbt::ByteArray(sky));
            tag.insert("BlockLight".to_owned(), Nbt::ByteArray(block_light));
            sections.push(Nbt::Compound(tag));
        }
        level.insert("Sections".to_owned(), Nbt::List(sections));
        level.insert(
            "Biomes".to_owned(),
            Nbt::ByteArray(self.biomes.iter().map(|&b| b as i8).collect()),
        );
        level.insert("HeightMap".to_owned(), Nbt::IntArray(self.height_map.to_vec()));

        let mut root = BTreeMap::new();
        root.insert("DataVersion".to_owned(), Nbt::Int(1343)); // Java 1.12.2
        root.insert("MegaCraftPalette".to_owned(), Nbt::String("numeric-1.12.2".to_owned()));
        root.insert(
            "MegaCraftBlocks16".to_owned(),
            Nbt::ByteArray(
                self.states
                    .iter()
                    .flat_map(|state| state.to_le_bytes())
                    .map(|byte| byte as i8)
                    .collect(),
            ),
        );
        root.insert("Level".to_owned(), Nbt::Compound(level));
        Nbt::Compound(root)
    }

    pub fn from_nbt(root: &Nbt) -> Result<Self, SaveError> {
        let level = root
            .get("Level")
            .and_then(Nbt::as_compound)
            .ok_or_else(|| SaveError::Format("chunk has no Level compound".to_owned()))?;
        let mut out = Self::new(
            level.get("xPos").and_then(Nbt::as_i32).unwrap_or(0),
            level.get("zPos").and_then(Nbt::as_i32).unwrap_or(0),
        );

        if let Some(bytes) = root.get("MegaCraftBlocks16").and_then(Nbt::as_bytes) {
            if bytes.len() >= out.states.len() * 2 {
                for (index, state) in out.states.iter_mut().enumerate() {
                    *state = u16::from_le_bytes([
                        bytes[index * 2] as u8,
                        bytes[index * 2 + 1] as u8,
                    ]);
                }
            }
        } else if let Some(sections) = level.get("Sections").and_then(Nbt::as_list) {
            for section in sections {
                let y = section.get("Y").and_then(|v| v.as_i32()).unwrap_or(0);
                if !(0..16).contains(&y) {
                    continue;
                }
                let blocks = section.get("Blocks").and_then(Nbt::as_bytes);
                let add = section.get("Add").and_then(Nbt::as_bytes);
                let Some(blocks) = blocks else {
                    continue;
                };
                let base = y as usize * 4096;
                for index in 0..4096usize.min(blocks.len()) {
                    let mut state = blocks[index] as u16;
                    if let Some(add) = add {
                        state |= (get_nibble(add, index) as u16) << 8;
                    }
                    out.states[base + index] = state;
                }
            }
        }

        if let Some(sections) = level.get("Sections").and_then(Nbt::as_list) {
            for section in sections {
                let y = section.get("Y").and_then(|v| v.as_i32()).unwrap_or(0);
                if !(0..16).contains(&y) {
                    continue;
                }
                let base = y as usize * 4096;
                for (key, target) in [
                    ("Skylight", &mut out.sky_light),
                    ("BlockLight", &mut out.block_light),
                ] {
                    if let Some(bytes) = section.get(key).and_then(Nbt::as_bytes) {
                        for index in 0..4096usize.min(bytes.len() * 2) {
                            target[base + index] = get_nibble(bytes, index);
                        }
                    }
                }
            }
        }

        if let Some(biomes) = level.get("Biomes").and_then(Nbt::as_bytes) {
            for (index, biome) in out.biomes.iter_mut().enumerate() {
                *biome = biomes.get(index).copied().unwrap_or(0) as u8;
            }
        }
        if let Some(heights) = level.get("HeightMap").and_then(Nbt::as_ints) {
            for (index, height) in out.height_map.iter_mut().enumerate() {
                *height = heights.get(index).copied().unwrap_or(0);
            }
        }
        Ok(out)
    }
}

fn now_seconds() -> i64 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .unwrap_or_default()
        .as_secs() as i64
}

fn set_nibble(bytes: &mut [i8], index: usize, value: u8) {
    let byte = &mut bytes[index / 2];
    let raw = *byte as u8;
    let nibble = value & 0x0f;
    *byte = if index % 2 == 0 {
        ((raw & 0xf0) | nibble) as i8
    } else {
        ((raw & 0x0f) | (nibble << 4)) as i8
    };
}

fn get_nibble(bytes: &[i8], index: usize) -> u8 {
    let byte = bytes.get(index / 2).copied().unwrap_or(0) as u8;
    if index % 2 == 0 {
        byte & 0x0f
    } else {
        byte >> 4
    }
}

// ---------------------------------------------------------------------------
// Region files
// ---------------------------------------------------------------------------

fn region_slot(cx: i32, cz: i32) -> usize {
    let x = cx.rem_euclid(32) as usize;
    let z = cz.rem_euclid(32) as usize;
    x + z * 32
}

fn region_filename(cx: i32, cz: i32) -> String {
    format!("r.{}.{}.mca", cx.div_euclid(32), cz.div_euclid(32))
}

fn read_u24(data: &[u8]) -> usize {
    ((data[0] as usize) << 16) | ((data[1] as usize) << 8) | data[2] as usize
}

fn write_u24(data: &mut [u8], value: usize) {
    data[0] = ((value >> 16) & 0xff) as u8;
    data[1] = ((value >> 8) & 0xff) as u8;
    data[2] = (value & 0xff) as u8;
}

fn decompress(data: &[u8], kind: u8) -> Result<Vec<u8>, SaveError> {
    match kind {
        2 => miniz_oxide::inflate::decompress_to_vec_zlib_with_limit(data, MAX_NBT)
            .map_err(|error| SaveError::Compression(format!("zlib: {error:?}"))),
        1 => {
            if data.len() < 18 || data[0] != 0x1f || data[1] != 0x8b {
                return Err(SaveError::Compression("bad gzip header".to_owned()));
            }
            let flags = data[3];
            let mut pos = 10usize;
            if flags & 0x04 != 0 {
                let extra = u16::from_le_bytes([data[pos], data[pos + 1]]) as usize;
                pos += 2 + extra;
            }
            if flags & 0x08 != 0 {
                while data.get(pos) != Some(&0) && pos < data.len() {
                    pos += 1;
                }
                pos += 1;
            }
            if flags & 0x10 != 0 {
                while data.get(pos) != Some(&0) && pos < data.len() {
                    pos += 1;
                }
                pos += 1;
            }
            if flags & 0x02 != 0 {
                pos += 2;
            }
            if pos >= data.len() - 8 {
                return Err(SaveError::Compression("bad gzip payload".to_owned()));
            }
            miniz_oxide::inflate::decompress_to_vec_with_limit(
                &data[pos..data.len() - 8],
                MAX_NBT,
            )
            .map_err(|error| SaveError::Compression(format!("gzip: {error:?}")))
        }
        other => Err(SaveError::Compression(format!("unknown compression {other}"))),
    }
}

pub struct RegionFile {
    path: PathBuf,
    data: Vec<u8>,
}

impl RegionFile {
    pub fn open(path: impl AsRef<Path>) -> Result<Self, SaveError> {
        let path = path.as_ref().to_path_buf();
        let mut data = if path.exists() {
            fs::read(&path)?
        } else {
            vec![0u8; HEADER]
        };
        if data.len() < HEADER {
            data.resize(HEADER, 0);
        }
        Ok(Self { path, data })
    }

    pub fn path(&self) -> &Path {
        &self.path
    }

    pub fn flush(&self) -> Result<(), SaveError> {
        if let Some(parent) = self.path.parent() {
            fs::create_dir_all(parent)?;
        }
        fs::write(&self.path, &self.data)?;
        Ok(())
    }

    pub fn read_chunk(&self, cx: i32, cz: i32) -> Result<Option<Nbt>, SaveError> {
        let slot = region_slot(cx, cz) * 4;
        let offset = read_u24(&self.data[slot..slot + 3]);
        let sectors = self.data[slot + 3] as usize;
        if offset == 0 || sectors == 0 {
            return Ok(None);
        }
        let start = offset * SECTOR;
        let end = start
            .checked_add(sectors * SECTOR)
            .ok_or_else(|| SaveError::Format("region sector overflow".to_owned()))?;
        let bytes = self
            .data
            .get(start..end)
            .ok_or_else(|| SaveError::Format("region sector outside file".to_owned()))?;
        let length = be_i32(&bytes[0..4]) as usize;
        if length < 2 || length + 4 > bytes.len() {
            return Err(SaveError::Format("invalid chunk length".to_owned()));
        }
        let kind = bytes[4];
        let payload = decompress(&bytes[5..4 + length], kind)?;
        parse_nbt(&payload).map(Some)
    }

    pub fn write_chunk(&mut self, cx: i32, cz: i32, root: &Nbt) -> Result<(), SaveError> {
        let compressed = miniz_oxide::deflate::compress_to_vec_zlib(
            &write_nbt("", root),
            6,
        );
        let mut payload = Vec::with_capacity(compressed.len() + 5);
        payload.extend_from_slice(&((compressed.len() + 1) as i32).to_be_bytes());
        payload.push(2); // zlib
        payload.extend_from_slice(&compressed);
        let needed = payload.len().div_ceil(SECTOR).max(1);
        if needed > 255 {
            return Err(SaveError::Format("chunk exceeds 255 sectors".to_owned()));
        }

        let slot = region_slot(cx, cz) * 4;
        let old_offset = read_u24(&self.data[slot..slot + 3]);
        let old_sectors = self.data[slot + 3] as usize;
        let mut used = vec![false; self.data.len().div_ceil(SECTOR).max(2)];
        used[0] = true;
        used[1] = true;
        for index in 0..REGION_CHUNKS {
            let entry = index * 4;
            let offset = read_u24(&self.data[entry..entry + 3]);
            let sectors = self.data[entry + 3] as usize;
            if offset >= 2 && sectors > 0 {
                for sector in offset..offset + sectors {
                    if let Some(slot) = used.get_mut(sector) {
                        *slot = true;
                    }
                }
            }
        }
        if old_offset >= 2 {
            for sector in old_offset..old_offset + old_sectors {
                if let Some(slot) = used.get_mut(sector) {
                    *slot = false;
                }
            }
        }

        let offset = if old_offset >= 2 && old_sectors >= needed {
            old_offset
        } else {
            let mut candidate = 2;
            loop {
                while candidate + needed > used.len() {
                    used.push(false);
                }
                if !used[candidate..candidate + needed].iter().any(|&taken| taken) {
                    break candidate;
                }
                candidate += 1;
            }
        };

        let start = offset * SECTOR;
        let end = start + needed * SECTOR;
        if self.data.len() < end {
            self.data.resize(end, 0);
        }
        self.data[start..start + payload.len()].copy_from_slice(&payload);
        for byte in &mut self.data[start + payload.len()..end] {
            *byte = 0;
        }
        write_u24(&mut self.data[slot..slot + 3], offset);
        self.data[slot + 3] = needed as u8;
        let timestamp = slot + SECTOR;
        self.data[timestamp..timestamp + 4]
            .copy_from_slice(&(now_seconds() as i32).to_be_bytes());
        Ok(())
    }
}

pub fn region_path(world_dir: impl AsRef<Path>, cx: i32, cz: i32) -> PathBuf {
    world_dir.as_ref().join("region").join(region_filename(cx, cz))
}

/// Load a chunk from disk, generating and persisting it on first use.
pub fn load_or_generate_chunk(
    world_dir: impl AsRef<Path>,
    seed: i64,
    cx: i32,
    cz: i32,
) -> Result<WorldChunk, SaveError> {
    let path = region_path(world_dir, cx, cz);
    let mut region = RegionFile::open(&path)?;
    if let Some(nbt) = region.read_chunk(cx, cz)? {
        return WorldChunk::from_nbt(&nbt);
    }
    let chunk = WorldChunk::from_generated_with_seed(generated_chunk(seed, cx, cz), seed);
    region.write_chunk(cx, cz, &chunk.to_nbt())?;
    region.flush()?;
    Ok(chunk)
}

// ---------------------------------------------------------------------------
// level.json / player.json
// ---------------------------------------------------------------------------

#[derive(Debug, Clone, PartialEq)]
pub struct WorldMetadata {
    data: Json,
}

impl WorldMetadata {
    pub fn new(name: &str, seed: i64) -> Self {
        let mut spawn = BTreeMap::new();
        spawn.insert("x".to_owned(), Json::Number(0.0));
        spawn.insert("y".to_owned(), Json::Number(64.0));
        spawn.insert("z".to_owned(), Json::Number(0.0));
        let mut data = BTreeMap::new();
        data.insert("name".to_owned(), Json::String(name.to_owned()));
        data.insert("seed".to_owned(), Json::Number(seed as f64));
        data.insert("generatorVersion".to_owned(), Json::Number(16.0));
        data.insert("MegaCraftPalette".to_owned(), Json::String("numeric-1.12.2".to_owned()));
        data.insert("LastPlayed".to_owned(), Json::Number(now_seconds() as f64));
        data.insert("time".to_owned(), Json::Number(1_000.0));
        data.insert("raining".to_owned(), Json::Bool(false));
        data.insert("spawn".to_owned(), Json::Object(spawn));
        Self { data: Json::Object(data) }
    }

    pub fn read(path: impl AsRef<Path>) -> Result<Self, SaveError> {
        let text = fs::read_to_string(path)?;
        let data = crate::json::parse(&text).map_err(SaveError::Format)?;
        Ok(Self { data })
    }

    pub fn read_or_new(path: impl AsRef<Path>, name: &str, seed: i64) -> Self {
        Self::read(path).unwrap_or_else(|_| Self::new(name, seed))
    }

    pub fn get(&self, key: &str) -> Option<&Json> {
        self.data.get(key)
    }

    pub fn set(&mut self, key: impl Into<String>, value: Json) {
        if let Json::Object(map) = &mut self.data {
            map.insert(key.into(), value);
        }
    }

    pub fn to_json(&self) -> String {
        self.data.to_json_string()
    }

    pub fn save(&self, path: impl AsRef<Path>) -> Result<(), SaveError> {
        let path = path.as_ref();
        if let Some(parent) = path.parent() {
            fs::create_dir_all(parent)?;
        }
        fs::write(path, self.to_json())?;
        Ok(())
    }
}

pub fn level_path(world_dir: impl AsRef<Path>) -> PathBuf {
    world_dir.as_ref().join("level.json")
}

pub fn player_path(world_dir: impl AsRef<Path>) -> PathBuf {
    world_dir.as_ref().join("player.json")
}

// ---------------------------------------------------------------------------
// In-memory world used by the Lua bridge before a world directory is selected.
// ---------------------------------------------------------------------------

static WORLD: std::sync::OnceLock<std::sync::Mutex<WorldChunk>> = std::sync::OnceLock::new();
static METADATA: std::sync::OnceLock<std::sync::Mutex<WorldMetadata>> = std::sync::OnceLock::new();

pub fn world() -> &'static std::sync::Mutex<WorldChunk> {
    WORLD.get_or_init(|| {
        std::sync::Mutex::new(WorldChunk::from_generated_with_seed(generated_chunk(403, 0, 0), 403))
    })
}

pub fn metadata() -> &'static std::sync::Mutex<WorldMetadata> {
    METADATA.get_or_init(|| std::sync::Mutex::new(WorldMetadata::new("MegaCraft", 403)))
}

static ACTIVE_WORLD: std::sync::OnceLock<std::sync::Mutex<Option<String>>> = std::sync::OnceLock::new();
/// Absolute world tick shared by Lua, the renderer and `level.json`.
static WORLD_TIME: AtomicI64 = AtomicI64::new(1_000);
static RAINING: AtomicBool = AtomicBool::new(false);

pub fn world_time() -> i64 {
    WORLD_TIME.load(Ordering::Relaxed)
}

/// Set the absolute tick, matching `Level:setTime` modulo the day length.
pub fn set_world_time(value: i64) {
    WORLD_TIME.store(value.rem_euclid(crate::lighting::DAY_LENGTH), Ordering::Relaxed);
}

/// Advance the world clock; the renderer calls this once per rendered tick.
pub fn advance_world_time(delta: i64) {
    let next = world_time() + delta;
    set_world_time(next);
}

pub fn is_raining() -> bool {
    RAINING.load(Ordering::Relaxed)
}

pub fn set_raining(value: bool) {
    RAINING.store(value, Ordering::Relaxed);
}

fn active_slot() -> &'static std::sync::Mutex<Option<String>> {
    ACTIVE_WORLD.get_or_init(|| std::sync::Mutex::new(None))
}

/// Mark a local world as the active one. Called by `g.worlds.register/enter`.
pub fn activate_world(id: &str) {
    if let Ok(mut active) = active_slot().lock() {
        *active = Some(id.to_owned());
    }
}

/// Clear the active world id. Used by tests and by explicit world teardown.
pub fn clear_active_world() {
    if let Ok(mut active) = active_slot().lock() {
        *active = None;
    }
}

pub fn active_world() -> Option<String> {
    active_slot()
        .lock()
        .ok()
        .and_then(|active| active.clone())
}

pub fn is_local_world() -> bool {
    active_world().is_some()
}

/// Persist the active in-memory chunk and JSON metadata into a world folder.
pub fn save_world(world_dir: impl AsRef<Path>) -> Result<(), SaveError> {
    let dir = world_dir.as_ref();
    fs::create_dir_all(dir.join("region"))?;
    let snapshot = {
        let chunk = world().lock().map_err(|_| SaveError::Format("world lock poisoned".to_owned()))?;
        chunk.clone()
    };
    let mut region = RegionFile::open(region_path(dir, snapshot.x, snapshot.z))?;
    region.write_chunk(snapshot.x, snapshot.z, &snapshot.to_nbt())?;
    region.flush()?;

    let mut meta = {
        let data = metadata()
            .lock()
            .map_err(|_| SaveError::Format("metadata lock poisoned".to_owned()))?;
        data.clone()
    };
    meta.set("time", Json::Number(world_time() as f64));
    meta.set("raining", Json::Bool(is_raining()));
    meta.save(level_path(dir))?;

    let mut player = WorldMetadata::read_or_new(player_path(dir), "player", 0);
    player.set("world", Json::String(active_world().unwrap_or_else(|| "local".to_owned())));
    player.save(player_path(dir))?;
    Ok(())
}

/// Load a world folder, generating the spawn chunk when it is missing.
pub fn load_world(
    world_dir: impl AsRef<Path>,
    id: &str,
    fallback_name: &str,
    fallback_seed: i64,
) -> Result<(), SaveError> {
    let dir = world_dir.as_ref();
    let meta = WorldMetadata::read_or_new(level_path(dir), fallback_name, fallback_seed);
    if let Some(time) = meta.get("time").and_then(Json::as_f64) {
        set_world_time(time as i64);
    }
    if let Some(crate::json::Json::Bool(raining)) = meta.get("raining") {
        set_raining(*raining);
    }
    let seed = meta.get("seed").and_then(Json::as_f64).unwrap_or(fallback_seed as f64) as i64;
    let chunk = load_or_generate_chunk(dir, seed, 0, 0)?;

    *metadata()
        .lock()
        .map_err(|_| SaveError::Format("metadata lock poisoned".to_owned()))? = meta;
    *world()
        .lock()
        .map_err(|_| SaveError::Format("world lock poisoned".to_owned()))? = chunk;
    activate_world(id);
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn nbt_round_trip_preserves_every_tag() {
        let mut level = BTreeMap::new();
        level.insert("name".to_owned(), Nbt::String("MegaCraft".to_owned()));
        level.insert("flags".to_owned(), Nbt::ByteArray(vec![1, -2, 3]));
        level.insert("numbers".to_owned(), Nbt::IntArray(vec![1, -2, 3]));
        level.insert("longs".to_owned(), Nbt::LongArray(vec![i64::MAX, -1]));
        level.insert("nested".to_owned(), Nbt::List(vec![Nbt::Int(7), Nbt::Int(8)]));
        let root = Nbt::Compound(level);
        let bytes = write_nbt("", &root);
        assert_eq!(parse_nbt(&bytes).expect("round trip"), root);
    }

    #[test]
    fn block_entities_round_trip_and_clear_by_chunk() {
        let _guard = WORLD_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let _network_guard = crate::network::NETWORK_TEST_LOCK
            .lock()
            .unwrap_or_else(|e| e.into_inner());
        clear_block_entities();
        let tag = Nbt::Compound(BTreeMap::from([
            ("id".to_owned(), Nbt::String("minecraft:chest".to_owned())),
            ("locked".to_owned(), Nbt::Byte(1)),
        ]));
        assert!(set_block_entity(48, 64, -60, tag.clone()).is_none());
        assert_eq!(block_entity(48, 64, -60), Some(tag.clone()));

        let json = nbt_to_json(&tag);
        assert_eq!(json.get("id").and_then(Json::as_str), Some("minecraft:chest"));
        assert_eq!(json.get("locked").and_then(Json::as_f64), Some(1.0));

        clear_block_entities_in_chunk(3, -4);
        assert!(block_entity(48, 64, -60).is_none());
        set_block_entity(48, 64, -60, tag);
        clear_block_entities();
        assert!(block_entity(48, 64, -60).is_none());
    }

    #[test]
    fn zlib_round_trip_matches_miniz() {
        let text = b" MegaCraft save payload ".repeat(40);
        let compressed = miniz_oxide::deflate::compress_to_vec_zlib(&text, 6);
        let restored = decompress(&compressed, 2).expect("zlib payload");
        assert_eq!(restored, text);
    }

    #[test]
    fn region_writes_and_reads_generated_chunk() {
        let chunk = WorldChunk::from_generated_with_seed(generated_chunk(403, 0, 0), 403);
        let nbt = chunk.to_nbt();
        let nbt_bytes = write_nbt("", &nbt);
        assert_eq!(parse_nbt(&nbt_bytes).expect("chunk nbt"), nbt);

        let dir = std::env::temp_dir().join(format!("megacraft-save-test-{}", std::process::id()));
        let _ = fs::remove_dir_all(&dir);
        let loaded = load_or_generate_chunk(&dir, 403, 0, 0).expect("generate and save");
        assert_eq!(loaded.states, chunk.states);
        assert_eq!(loaded.biomes, chunk.biomes);
        assert_eq!(loaded.height_map, chunk.height_map);
        let again = load_or_generate_chunk(&dir, 403, 0, 0).expect("reload");
        assert_eq!(again.states, chunk.states);
        assert!(region_path(&dir, 0, 0).exists());
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn world_clock_wraps_and_metadata_keeps_weather() {
        set_world_time(crate::lighting::DAY_LENGTH - 1);
        advance_world_time(2);
        assert_eq!(world_time(), 1);
        set_raining(true);

        let dir = std::env::temp_dir().join(format!("megacraft-clock-test-{}", std::process::id()));
        let _ = fs::remove_dir_all(&dir);
        let mut meta = WorldMetadata::new("clock-world", 403);
        meta.set("time", Json::Number(world_time() as f64));
        meta.set("raining", Json::Bool(is_raining()));
        meta.save(level_path(&dir)).expect("save metadata");
        let loaded = WorldMetadata::read(level_path(&dir)).expect("load metadata");
        assert_eq!(loaded.get("time").and_then(Json::as_f64), Some(1.0));
        assert!(matches!(loaded.get("raining"), Some(Json::Bool(true))));
        set_raining(false);
        let _ = fs::remove_dir_all(&dir);
    }

    #[test]
    fn metadata_round_trip_preserves_values() {
        let dir = std::env::temp_dir().join(format!("megacraft-meta-test-{}", std::process::id()));
        let _ = fs::remove_dir_all(&dir);
        let mut meta = WorldMetadata::new("test-world", 403);
        meta.set("custom", Json::Bool(true));
        meta.save(level_path(&dir)).expect("save metadata");
        let loaded = WorldMetadata::read(level_path(&dir)).expect("load metadata");
        assert_eq!(loaded.get("custom"), Some(&Json::Bool(true)));
        assert_eq!(loaded.get("seed").and_then(Json::as_f64), Some(403.0));
        let _ = fs::remove_dir_all(&dir);
    }
}
