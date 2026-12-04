//! Clean-room codecs for Java Edition protocol 340 (Minecraft 1.12.2).
//!
//! The original binary advertises `Java340 chunk packet length`, so the live
//! bridge uses these packet layouts instead of the newer flattened format.
//! 1.12.2 still uses numeric block states (`block id << 4 | metadata`) in both
//! chunk palettes and block-change packets, which matches the vendored world
//! representation. Everything here is a pure function and is host-tested.

use crate::save::{block_index, Nbt, WorldChunk};
use megacraft_worldgen::blocks::block_of;

pub const PLAY: u8 = 0x20;

#[derive(Debug, Clone, PartialEq)]
pub struct JavaChunk {
    pub chunk: WorldChunk,
    /// World-space tile entity payloads; coordinates come from the NBT `x/y/z`
    /// fields, with the chunk coordinates as fallback when a tag omits them.
    pub block_entities: Vec<(i32, i32, i32, Nbt)>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct BlockChange {
    pub x: i32,
    pub y: i32,
    pub z: i32,
    pub state: u16,
}

#[derive(Debug, Clone, PartialEq)]
pub struct MultiBlockChange {
    pub chunk_x: i32,
    pub chunk_z: i32,
    pub changes: Vec<BlockChange>,
}

#[derive(Debug, Clone, PartialEq)]
pub struct PlayerListDelta {
    pub joined: Vec<String>,
    pub left: Vec<String>,
}

#[derive(Debug, Clone, Copy, PartialEq)]
pub struct PlayerPosition {
    pub x: f64,
    pub y: f64,
    pub z: f64,
    pub yaw: f32,
    pub pitch: f32,
    pub flags: u8,
    pub teleport_id: i32,
}

#[derive(Debug, Clone, PartialEq)]
pub struct SpawnEntity {
    pub id: i64,
    pub uuid: String,
    pub kind: String,
    pub x: f64,
    pub y: f64,
    pub z: f64,
    pub yaw: f32,
    pub pitch: f32,
}

#[derive(Debug, Clone, Copy, PartialEq)]
pub struct EntityMove {
    pub id: i64,
    pub dx: f64,
    pub dy: f64,
    pub dz: f64,
    pub yaw: Option<f32>,
    pub pitch: Option<f32>,
}

#[derive(Debug, Clone, Copy, PartialEq)]
pub struct EntityTeleport {
    pub id: i64,
    pub x: f64,
    pub y: f64,
    pub z: f64,
    pub yaw: f32,
    pub pitch: f32,
}

#[derive(Debug, Clone, PartialEq)]
pub struct Explosion {
    pub x: f32,
    pub y: f32,
    pub z: f32,
    pub strength: f32,
    pub records: Vec<(i8, i8, i8)>,
    pub motion: (f32, f32, f32),
}

#[derive(Debug, Clone, PartialEq)]
pub struct BossBar {
    pub uuid: String,
    pub action: i32,
    pub title: String,
    pub health: f32,
    pub color: i32,
    pub division: i32,
    pub flags: u8,
}

#[derive(Debug, Clone, PartialEq)]
pub struct Particle {
    pub particle_id: i32,
    pub long_distance: bool,
    pub x: f32,
    pub y: f32,
    pub z: f32,
    pub offset: (f32, f32, f32),
    pub data: f32,
    pub count: i32,
    pub arguments: Vec<i32>,
}

#[derive(Debug, Clone, PartialEq)]
pub struct EntityModifier {
    pub uuid: String,
    pub amount: f64,
    pub operation: i8,
}

#[derive(Debug, Clone, PartialEq)]
pub struct EntityProperty {
    pub key: String,
    pub value: f64,
    pub modifiers: Vec<EntityModifier>,
}

#[derive(Debug, Clone, PartialEq)]
pub struct EntityProperties {
    pub entity_id: i32,
    pub properties: Vec<EntityProperty>,
}

#[derive(Debug, Clone, Copy, PartialEq)]
pub struct VehicleMove {
    pub x: f64,
    pub y: f64,
    pub z: f64,
    pub yaw: f32,
    pub pitch: f32,
}

struct Cursor<'a> {
    data: &'a [u8],
    offset: usize,
}

impl<'a> Cursor<'a> {
    fn new(data: &'a [u8]) -> Self {
        Self { data, offset: 0 }
    }

    fn take(&mut self, count: usize) -> Result<&'a [u8], String> {
        let end = self.offset.checked_add(count).ok_or("length overflow")?;
        let slice = self.data.get(self.offset..end).ok_or("packet body is shorter than expected")?;
        self.offset = end;
        Ok(slice)
    }

    fn u8(&mut self) -> Result<u8, String> {
        Ok(self.take(1)?[0])
    }

    fn bool(&mut self) -> Result<bool, String> {
        Ok(self.u8()? != 0)
    }

    fn i16(&mut self) -> Result<i16, String> {
        Ok(i16::from_be_bytes(self.take(2)?.try_into().expect("2 bytes")))
    }

    fn i32(&mut self) -> Result<i32, String> {
        Ok(i32::from_be_bytes(self.take(4)?.try_into().expect("4 bytes")))
    }

    fn i64(&mut self) -> Result<i64, String> {
        Ok(i64::from_be_bytes(self.take(8)?.try_into().expect("8 bytes")))
    }

    fn slot(&mut self) -> Result<Option<(i16, u8, i16)>, String> {
        let item_id = self.i16()?;
        if item_id < 0 {
            return Ok(None);
        }
        let count = self.u8()?;
        let damage = self.i16()?;
        let _nbt = self.nbt()?;
        Ok(Some((item_id, count, damage)))
    }

    fn nbt(&mut self) -> Result<(), String> {
        let tag = self.u8()?;
        if tag == 0 {
            return Ok(());
        }
        let name_len = self.i16()? as usize;
        self.take(name_len)?;
        self.skip_nbt_payload(tag)
    }

    fn skip_nbt_payload(&mut self, tag: u8) -> Result<(), String> {
        match tag {
            1 => { self.take(1)?; }
            2 => { self.take(2)?; }
            3 => { self.take(4)?; }
            4 => { self.take(8)?; }
            5 => { self.take(4)?; }
            6 => { self.take(8)?; }
            7 => {
                let len = self.i32()? as usize;
                self.take(len)?;
            }
            8 => {
                let len = self.i16()? as usize;
                self.take(len)?;
            }
            9 => {
                let item_tag = self.u8()?;
                let len = self.i32()? as usize;
                for _ in 0..len {
                    self.skip_nbt_payload(item_tag)?;
                }
            }
            10 => loop {
                let child_tag = self.u8()?;
                if child_tag == 0 { break; }
                let name_len = self.i16()? as usize;
                self.take(name_len)?;
                self.skip_nbt_payload(child_tag)?;
            },
            11 => {
                let len = self.i32()? as usize;
                self.take(len.checked_mul(4).ok_or("nbt int array overflow")?)?;
            }
            12 => {
                let len = self.i32()? as usize;
                self.take(len.checked_mul(8).ok_or("nbt long array overflow")?)?;
            }
            _ => return Err(format!("unsupported NBT tag {tag} in slot")),
        }
        Ok(())
    }

    fn f32(&mut self) -> Result<f32, String> {
        Ok(f32::from_bits(self.take(4)?.try_into().map(u32::from_be_bytes).expect("4 bytes")))
    }

    fn f64(&mut self) -> Result<f64, String> {
        Ok(f64::from_bits(self.take(8)?.try_into().map(u64::from_be_bytes).expect("8 bytes")))
    }

    fn varlong(&mut self) -> Result<i64, String> {
        let mut num_read = 0u32;
        let mut result: u64 = 0;
        loop {
            let read = self.u8()?;
            result |= ((read & 0x7f) as u64) << (7 * num_read);
            num_read += 1;
            if num_read > 10 {
                return Err("Java varlong is too large".to_owned());
            }
            if read & 0x80 == 0 {
                break;
            }
        }
        Ok(result as i64)
    }

    fn varint(&mut self) -> Result<i32, String> {
        let mut value: u32 = 0;
        for index in 0..5 {
            let byte = self.u8()?;
            value |= ((byte & 0x7f) as u32) << (7 * index);
            if byte & 0x80 == 0 {
                return Ok(value as i32);
            }
        }
        Err("unterminated VarInt".to_owned())
    }

    fn string(&mut self) -> Result<String, String> {
        let length = self.varint()?.max(0) as usize;
        let bytes = self.take(length)?;
        std::str::from_utf8(bytes).map(str::to_owned).map_err(|e| e.to_string())
    }

    /// Java encodes UUIDs as two big-endian longs.
    fn uuid(&mut self) -> Result<String, String> {
        let high = self.i64()? as u64;
        let low = self.i64()? as u64;
        Ok(format!("{high:016x}{low:016x}"))
    }
}

fn check_id(body: &[u8], expected: u8, name: &str) -> Result<(), String> {
    if body.first() == Some(&expected) {
        Ok(())
    } else {
        Err(format!("unexpected {name} packet"))
    }
}

fn sign_extend(value: u64, bits: u32) -> i64 {
    let shift = 64 - bits;
    ((value << shift) as i64) >> shift
}

fn encode_position(x: i32, y: i32, z: i32) -> [u8; 8] {
    let packed = (((x as i64 & 0x3ff_ffff) as u64) << 38)
        | (((y as i64 & 0xfff) as u64) << 26)
        | ((z as i64 & 0x3ff_ffff) as u64);
    packed.to_be_bytes()
}

/// Java `Position`: 26-bit X/Z and 12-bit Y, big-endian in one Long.
fn read_position(cursor: &mut Cursor<'_>) -> Result<(i32, i32, i32), String> {
    let packed = cursor.i64()? as u64;
    Ok((
        sign_extend(packed >> 38, 26) as i32,
        sign_extend(packed >> 26, 12) as i32,
        sign_extend(packed & 0x03ff_ffff, 26) as i32,
    ))
}

fn unpack_light(target: &mut [u8], base: usize, packed: &[u8]) {
    for index in 0..4096 {
        let byte = packed[index / 2];
        let nibble = if index % 2 == 0 { byte & 0x0f } else { byte >> 4 };
        target[base + index] = nibble;
    }
}

/// Parse Java `Chunk Data` (0x20) into the same chunk layout used by saves and
/// the terrain mesher. `dimension` decides whether the server included the
/// optional 2048-byte sky-light array: only the Overworld carries it.
pub fn parse_chunk_data(body: &[u8], dimension: i32) -> Result<JavaChunk, String> {
    check_id(body, PLAY, "chunk data")?;
    let mut cursor = Cursor::new(&body[1..]);
    let chunk_x = cursor.i32()?;
    let chunk_z = cursor.i32()?;
    let ground_up = cursor.bool()?;
    let primary_mask = cursor.varint()? as u32;
    let size = cursor.varint()?;
    if size < 0 {
        return Err("negative chunk data size".to_owned());
    }
    // `cursor` starts after the packet ID, so convert its offset back to a
    // whole-packet index before slicing the declared byte array.
    let data_start = 1 + cursor.offset;
    let data_end = data_start
        .checked_add(size as usize)
        .ok_or("chunk data size overflow")?;
    if body.len() < data_end {
        return Err("chunk data is shorter than its declared size".to_owned());
    }
    let mut data = Cursor::new(&body[data_start..data_end]);
    let mut chunk = WorldChunk::new(chunk_x, chunk_z);
    let include_sky = dimension == 0;

    for section in 0..16usize {
        if primary_mask & (1 << section) == 0 {
            continue;
        }
        let bits = data.u8()?;
        if bits == 0 || bits > 16 {
            return Err(format!("unsupported bits per block {bits}"));
        }
        let effective = if bits <= 4 { 4 } else { bits } as usize;
        let palette_length = data.varint()?;
        if effective >= 9 {
            if palette_length != 0 {
                return Err("direct palette must be empty".to_owned());
            }
        } else if palette_length <= 0 || palette_length > 256 {
            return Err("indirect palette has an invalid length".to_owned());
        }
        let mut palette = Vec::with_capacity(palette_length.max(0) as usize);
        for _ in 0..palette_length {
            palette.push(data.varint()? as u16);
        }

        let long_count = data.varint()?;
        let expected_longs = 64usize * effective;
        if long_count < 0 || long_count as usize != expected_longs {
            return Err(format!(
                "chunk section needs {expected_longs} longs, got {long_count}"
            ));
        }
        let bytes = data.take(expected_longs * 8)?;
        let longs: Vec<u64> = bytes
            .chunks_exact(8)
            .map(|chunk| u64::from_be_bytes(chunk.try_into().expect("8 bytes")))
            .collect();
        let mask = if effective == 64 { u64::MAX } else { (1u64 << effective) - 1 };
        let base = section * 4096;
        for index in 0..4096usize {
            let bit = index * effective;
            let first = bit / 64;
            let shift = (bit % 64) as u32;
            let raw = if shift as usize + effective <= 64 {
                longs[first] >> shift
            } else {
                (longs[first] >> shift) | (longs[first + 1] << (64 - shift))
            } & mask;
            let state = if effective >= 9 {
                raw as u16
            } else {
                *palette.get(raw as usize).ok_or("palette index is out of range")?
            };
            chunk.states[base + index] = state;
        }

        let block_light = data.take(2048)?;
        unpack_light(&mut chunk.block_light, base, block_light);
        if include_sky {
            let sky_light = data.take(2048)?;
            unpack_light(&mut chunk.sky_light, base, sky_light);
        } else {
            // The Nether and End do not transmit sky light; full sky keeps the
            // mesher from rendering those chunks as if they were underground.
            chunk.sky_light[base..base + 4096].fill(15);
        }
    }

    if ground_up {
        let biomes = data.take(256)?;
        chunk.biomes.copy_from_slice(biomes);
    }

    // Block entities are length-prefixed NBT payloads after the byte array.
    // Keep the generic tree so signs/chests and unknown MegaCraft tags are not
    // thrown away; coordinates come from the tag or the chunk origin.
    let mut tail = Cursor::new(&body[data_end..]);
    let entities = tail.varint()?.max(0) as usize;
    let mut block_entities = Vec::with_capacity(entities.min(1024));
    for _ in 0..entities {
        let length = tail.varint()?.max(0) as usize;
        let payload = tail.take(length)?;
        let nbt = crate::save::parse_nbt(payload).map_err(|e| e.to_string())?;
        let coordinate = |key: &str| nbt.get(key).and_then(Nbt::as_i32);
        block_entities.push((
            coordinate("x").unwrap_or(chunk.x * 16),
            coordinate("y").unwrap_or(0),
            coordinate("z").unwrap_or(chunk.z * 16),
            nbt,
        ));
    }

    for z in 0..16i32 {
        for x in 0..16i32 {
            let mut height = 0;
            for y in (0..256i32).rev() {
                if block_of(chunk.states[block_index(x, y, z)]) != 0 {
                    height = y + 1;
                    break;
                }
            }
            chunk.height_map[(z * 16 + x) as usize] = height;
        }
    }

    Ok(JavaChunk { chunk, block_entities })
}

/// Parse `Unload Chunk` (0x1D).
pub fn parse_unload_chunk(body: &[u8]) -> Result<(i32, i32), String> {
    check_id(body, 0x1d, "unload chunk")?;
    let mut cursor = Cursor::new(&body[1..]);
    Ok((cursor.i32()?, cursor.i32()?))
}

/// Parse `Block Change` (0x0B).
pub fn parse_block_change(body: &[u8]) -> Result<BlockChange, String> {
    check_id(body, 0x0b, "block change")?;
    let mut cursor = Cursor::new(&body[1..]);
    let (x, y, z) = read_position(&mut cursor)?;
    let state = cursor.varint()? as u16;
    Ok(BlockChange { x, y, z, state })
}

/// Parse `Multi Block Change` (0x10).
pub fn parse_multi_block_change(body: &[u8]) -> Result<MultiBlockChange, String> {
    check_id(body, 0x10, "multi block change")?;
    let mut cursor = Cursor::new(&body[1..]);
    let chunk_x = cursor.i32()?;
    let chunk_z = cursor.i32()?;
    let count = cursor.varint()?.max(0) as usize;
    let mut changes = Vec::with_capacity(count.min(4096));
    for _ in 0..count {
        let horizontal = cursor.u8()?;
        let y = cursor.u8()? as i32;
        let state = cursor.varint()? as u16;
        let x = (horizontal >> 4) as i32;
        let z = (horizontal & 0x0f) as i32;
        changes.push(BlockChange {
            x: chunk_x * 16 + x,
            y,
            z: chunk_z * 16 + z,
            state,
        });
    }
    Ok(MultiBlockChange { chunk_x, chunk_z, changes })
}

/// Parse `Player List Item` (0x2E on protocol 340, 0x38 on 1.8).
pub fn parse_player_list(body: &[u8], protocol: i32) -> Result<PlayerListDelta, String> {
    let expected = if protocol == 340 { 0x2e } else { 0x38 };
    check_id(body, expected, "player list")?;
    let mut cursor = Cursor::new(&body[1..]);
    let action = cursor.varint()?;
    let count = cursor.varint()?.max(0) as usize;
    let mut delta = PlayerListDelta { joined: Vec::new(), left: Vec::new() };
    for _ in 0..count {
        let uuid = if protocol == 340 { cursor.uuid()? } else { cursor.string()? };
        match action {
            0 => {
                let name = cursor.string()?;
                let properties = cursor.varint()?.max(0) as usize;
                for _ in 0..properties {
                    let _name = cursor.string()?;
                    let _value = cursor.string()?;
                    if cursor.bool()? {
                        let _signature = cursor.string()?;
                    }
                }
                let _gamemode = cursor.varint()?;
                let _ping = cursor.varint()?;
                if cursor.bool()? {
                    let _display = cursor.string()?;
                }
                delta.joined.push(name);
            }
            1 => {
                let _gamemode = cursor.varint()?;
            }
            2 => {
                let _ping = cursor.varint()?;
            }
            3 => {
                if cursor.bool()? {
                    let _display = cursor.string()?;
                }
            }
            4 => delta.left.push(uuid),
            _ => return Err(format!("unknown player list action {action}")),
        }
    }
    Ok(delta)
}

/// Parse `Player Position And Look` (0x2F). Relative coordinates are applied
/// to the last known position when one is supplied by the session state.
pub fn parse_player_position(
    body: &[u8],
    current: Option<(f64, f64, f64, f32, f32)>,
) -> Result<PlayerPosition, String> {
    check_id(body, 0x2f, "player position")?;
    let mut cursor = Cursor::new(&body[1..]);
    let (mut x, mut y, mut z) = (cursor.f64()?, cursor.f64()?, cursor.f64()?);
    let (mut yaw, mut pitch) = (cursor.f32()?, cursor.f32()?);
    let flags = cursor.u8()?;
    let teleport_id = cursor.varint()?;
    if flags & 0x01 != 0 {
        x += current.map(|c| c.0).unwrap_or(0.0);
    }
    if flags & 0x02 != 0 {
        y += current.map(|c| c.1).unwrap_or(0.0);
    }
    if flags & 0x04 != 0 {
        z += current.map(|c| c.2).unwrap_or(0.0);
    }
    if flags & 0x08 != 0 {
        yaw += current.map(|c| c.3).unwrap_or(0.0);
    }
    if flags & 0x10 != 0 {
        pitch += current.map(|c| c.4).unwrap_or(0.0);
    }
    Ok(PlayerPosition { x, y, z, yaw, pitch, flags, teleport_id })
}

/// Parse `Spawn Player` (0x05).
pub fn parse_spawn_player(body: &[u8]) -> Result<SpawnEntity, String> {
    check_id(body, 0x05, "spawn player")?;
    let mut cursor = Cursor::new(&body[1..]);
    let id = cursor.varint()? as i64;
    let uuid = cursor.uuid()?;
    let x = cursor.f64()?;
    let y = cursor.f64()?;
    let z = cursor.f64()?;
    let yaw = cursor.u8()? as f32 * 360.0 / 256.0;
    let pitch = cursor.u8()? as f32 * 360.0 / 256.0 - 180.0;
    Ok(SpawnEntity { id, uuid, kind: "player".to_owned(), x, y, z, yaw, pitch })
}

/// Parse `Spawn Mob` (0x03). The numeric registry type is kept verbatim; the
/// original mob models/AI were not recoverable, so no type is invented.
pub fn parse_spawn_mob(body: &[u8]) -> Result<SpawnEntity, String> {
    check_id(body, 0x03, "spawn mob")?;
    let mut cursor = Cursor::new(&body[1..]);
    let id = cursor.varint()? as i64;
    let uuid = cursor.uuid()?;
    let kind_id = cursor.varint()?;
    let x = cursor.f64()?;
    let y = cursor.f64()?;
    let z = cursor.f64()?;
    let yaw = cursor.u8()? as f32 * 360.0 / 256.0;
    let pitch = cursor.u8()? as f32 * 360.0 / 256.0 - 180.0;
    let _head_pitch = cursor.u8()?;
    let _velocity_x = cursor.i16()?;
    let _velocity_y = cursor.i16()?;
    let _velocity_z = cursor.i16()?;
    Ok(SpawnEntity { id, uuid, kind: format!("mob:{kind_id}"), x, y, z, yaw, pitch })
}

/// Parse `Spawn Object` (0x00). The object registry byte is kept verbatim and
/// the optional velocity is validated but not simulated here.
pub fn parse_spawn_object(body: &[u8]) -> Result<SpawnEntity, String> {
    check_id(body, 0x00, "spawn object")?;
    let mut cursor = Cursor::new(&body[1..]);
    let id = cursor.varint()? as i64;
    let uuid = cursor.uuid()?;
    let kind_id = cursor.u8()?;
    let x = cursor.f64()?;
    let y = cursor.f64()?;
    let z = cursor.f64()?;
    let pitch = cursor.u8()? as f32 * 360.0 / 256.0 - 180.0;
    let yaw = cursor.u8()? as f32 * 360.0 / 256.0;
    let data = cursor.i32()?;
    if data > 0 {
        let _velocity_x = cursor.i16()?;
        let _velocity_y = cursor.i16()?;
        let _velocity_z = cursor.i16()?;
    }
    Ok(SpawnEntity { id, uuid, kind: format!("object:{kind_id}"), x, y, z, yaw, pitch })
}

/// Parse `Spawn Experience Orb` (0x01).
pub fn parse_spawn_experience_orb(body: &[u8]) -> Result<SpawnEntity, String> {
    check_id(body, 0x01, "spawn experience orb")?;
    let mut cursor = Cursor::new(&body[1..]);
    let id = cursor.varint()? as i64;
    let x = cursor.f64()?;
    let y = cursor.f64()?;
    let z = cursor.f64()?;
    let _count = cursor.i16()?;
    Ok(SpawnEntity {
        id,
        uuid: String::new(),
        kind: "xp_orb".to_owned(),
        x,
        y,
        z,
        yaw: 0.0,
        pitch: 0.0,
    })
}

/// Parse `Spawn Global Entity` (0x02), used by 1.12.2 for lightning bolts.
pub fn parse_spawn_global_entity(body: &[u8]) -> Result<SpawnEntity, String> {
    check_id(body, 0x02, "spawn global entity")?;
    let mut cursor = Cursor::new(&body[1..]);
    let id = cursor.varint()? as i64;
    let kind_id = cursor.u8()?;
    let x = cursor.f64()?;
    let y = cursor.f64()?;
    let z = cursor.f64()?;
    Ok(SpawnEntity {
        id,
        uuid: String::new(),
        kind: format!("global:{kind_id}"),
        x,
        y,
        z,
        yaw: 0.0,
        pitch: 0.0,
    })
}

/// Parse `Spawn Painting` (0x04). The painting title is kept as the entity kind
/// so callers can identify the artwork; rendering stays a generic placeholder.
pub fn parse_spawn_painting(body: &[u8]) -> Result<SpawnEntity, String> {
    check_id(body, 0x04, "spawn painting")?;
    let mut cursor = Cursor::new(&body[1..]);
    let id = cursor.varint()? as i64;
    let uuid = cursor.uuid()?;
    let title = cursor.string()?;
    let (x, y, z) = read_position(&mut cursor)?;
    let direction = cursor.u8()?;
    Ok(SpawnEntity {
        id,
        uuid,
        kind: format!("painting:{title}"),
        x: x as f64 + 0.5,
        y: y as f64 + 0.5,
        z: z as f64 + 0.5,
        yaw: direction as f32 * 90.0,
        pitch: 0.0,
    })
}

/// Parse `Entity Relative Move` (0x26).
pub fn parse_entity_relative_move(body: &[u8]) -> Result<EntityMove, String> {
    check_id(body, 0x26, "entity relative move")?;
    let mut cursor = Cursor::new(&body[1..]);
    let id = cursor.varint()? as i64;
    let move_delta = |cursor: &mut Cursor<'_>| -> Result<f64, String> {
        Ok(cursor.i16()? as f64 / 4096.0)
    };
    let dx = move_delta(&mut cursor)?;
    let dy = move_delta(&mut cursor)?;
    let dz = move_delta(&mut cursor)?;
    let _on_ground = cursor.bool()?;
    Ok(EntityMove { id, dx, dy, dz, yaw: None, pitch: None })
}

/// Parse `Entity Look And Relative Move` (0x27).
pub fn parse_entity_look_relative_move(body: &[u8]) -> Result<EntityMove, String> {
    check_id(body, 0x27, "entity look and relative move")?;
    let mut cursor = Cursor::new(&body[1..]);
    let id = cursor.varint()? as i64;
    let move_delta = |cursor: &mut Cursor<'_>| -> Result<f64, String> {
        Ok(cursor.i16()? as f64 / 4096.0)
    };
    let dx = move_delta(&mut cursor)?;
    let dy = move_delta(&mut cursor)?;
    let dz = move_delta(&mut cursor)?;
    let yaw = cursor.u8()? as f32 * 360.0 / 256.0;
    let pitch = cursor.u8()? as f32 * 360.0 / 256.0 - 180.0;
    let _on_ground = cursor.bool()?;
    Ok(EntityMove { id, dx, dy, dz, yaw: Some(yaw), pitch: Some(pitch) })
}

/// Parse `Entity Look` (0x28).
pub fn parse_entity_look(body: &[u8]) -> Result<EntityMove, String> {
    check_id(body, 0x28, "entity look")?;
    let mut cursor = Cursor::new(&body[1..]);
    let id = cursor.varint()? as i64;
    let yaw = cursor.u8()? as f32 * 360.0 / 256.0;
    let pitch = cursor.u8()? as f32 * 360.0 / 256.0 - 180.0;
    let _on_ground = cursor.bool()?;
    Ok(EntityMove { id, dx: 0.0, dy: 0.0, dz: 0.0, yaw: Some(yaw), pitch: Some(pitch) })
}

/// Parse `Entity Teleport` (0x4C).
pub fn parse_entity_teleport(body: &[u8]) -> Result<EntityTeleport, String> {
    check_id(body, 0x4c, "entity teleport")?;
    let mut cursor = Cursor::new(&body[1..]);
    let id = cursor.varint()? as i64;
    let x = cursor.f64()?;
    let y = cursor.f64()?;
    let z = cursor.f64()?;
    let yaw = cursor.u8()? as f32 * 360.0 / 256.0;
    let pitch = cursor.u8()? as f32 * 360.0 / 256.0 - 180.0;
    let _on_ground = cursor.bool()?;
    Ok(EntityTeleport { id, x, y, z, yaw, pitch })
}

/// Parse `Destroy Entities` (0x32).
pub fn parse_destroy_entities(body: &[u8]) -> Result<Vec<i64>, String> {
    check_id(body, 0x32, "destroy entities")?;
    let mut cursor = Cursor::new(&body[1..]);
    let count = cursor.varint()?.max(0) as usize;
    let mut ids = Vec::with_capacity(count.min(4096));
    for _ in 0..count {
        ids.push(cursor.varint()? as i64);
    }
    Ok(ids)
}

/// Parse `Update Block Entity` (0x09). Returns world position, action id, and
/// parsed NBT payload. 1.12.2 uses the same NBT format as chunk block entities.
pub fn parse_update_block_entity(body: &[u8]) -> Result<(i32, i32, i32, u8, crate::save::Nbt), String> {
    check_id(body, 0x09, "update block entity")?;
    let mut cursor = Cursor::new(&body[1..]);
    let (x, y, z) = read_position(&mut cursor)?;
    let action = cursor.u8()?;
    let rest = cursor.data.get(cursor.offset..).ok_or("missing block entity nbt")?;
    let nbt = crate::save::parse_nbt(rest).map_err(|err| err.to_string())?;
    Ok((x, y, z, action, nbt))
}

/// Parse `Keep Alive` (0x1F).
pub fn parse_keep_alive(body: &[u8]) -> Result<i64, String> {
    check_id(body, 0x1f, "keep alive")?;
    let mut cursor = Cursor::new(&body[1..]);
    cursor.i64()
}

/// Parse `Time Update` (0x47).
pub fn parse_time_update(body: &[u8]) -> Result<(i64, i64), String> {
    check_id(body, 0x47, "time update")?;
    let mut cursor = Cursor::new(&body[1..]);
    Ok((cursor.i64()?, cursor.i64()?))
}

/// Parse `Spawn Position` (0x46). The position is the world spawn point.
pub fn parse_spawn_position(body: &[u8]) -> Result<(i32, i32, i32), String> {
    check_id(body, 0x46, "spawn position")?;
    let mut cursor = Cursor::new(&body[1..]);
    read_position(&mut cursor)
}

/// Parse `Server Difficulty` (0x0D).
pub fn parse_server_difficulty(body: &[u8]) -> Result<u8, String> {
    check_id(body, 0x0d, "server difficulty")?;
    let mut cursor = Cursor::new(&body[1..]);
    cursor.u8()
}

/// Parse `Player Abilities` (0x2C).
pub fn parse_player_abilities(body: &[u8]) -> Result<(u8, f32, f32), String> {
    check_id(body, 0x2c, "player abilities")?;
    let mut cursor = Cursor::new(&body[1..]);
    let flags = cursor.u8()?;
    let fly_speed = cursor.f32()?;
    let fov_modifier = cursor.f32()?;
    Ok((flags, fly_speed, fov_modifier))
}

/// Parse `Update Health` (0x41).
pub fn parse_update_health(body: &[u8]) -> Result<(f32, i32, f32), String> {
    check_id(body, 0x41, "update health")?;
    let mut cursor = Cursor::new(&body[1..]);
    let health = cursor.f32()?;
    let food = cursor.varint()?;
    let saturation = cursor.f32()?;
    Ok((health, food, saturation))
}

/// Parse `Respawn` (0x35).
pub fn parse_respawn(body: &[u8]) -> Result<(i32, u8, u8, String), String> {
    check_id(body, 0x35, "respawn")?;
    let mut cursor = Cursor::new(&body[1..]);
    let dimension = cursor.i32()?;
    let difficulty = cursor.u8()?;
    let gamemode = cursor.u8()?;
    let level_type = cursor.string()?;
    Ok((dimension, difficulty, gamemode, level_type))
}

/// Parse `Held Item Change` clientbound (0x3A).
pub fn parse_held_item_change(body: &[u8]) -> Result<i8, String> {
    check_id(body, 0x3a, "held item change")?;
    let mut cursor = Cursor::new(&body[1..]);
    Ok(cursor.u8()? as i8)
}

/// Parse `Set Experience` (0x40).
pub fn parse_set_experience(body: &[u8]) -> Result<(f32, i32, i32), String> {
    check_id(body, 0x40, "set experience")?;
    let mut cursor = Cursor::new(&body[1..]);
    let experience_bar = cursor.f32()?;
    let level = cursor.varint()?;
    let total_experience = cursor.varint()?;
    Ok((experience_bar, level, total_experience))
}

/// Parse `Entity Status` (0x1B).
pub fn parse_entity_status(body: &[u8]) -> Result<(i32, i8), String> {
    check_id(body, 0x1b, "entity status")?;
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.i32()?;
    let status = cursor.u8()? as i8;
    Ok((entity_id, status))
}

/// Parse `Change Game State` (0x1E).
pub fn parse_change_game_state(body: &[u8]) -> Result<(u8, f32), String> {
    check_id(body, 0x1e, "change game state")?;
    let mut cursor = Cursor::new(&body[1..]);
    let reason = cursor.u8()?;
    let value = cursor.f32()?;
    Ok((reason, value))
}

/// Parse `Entity Head Rotation` (0x36).
pub fn parse_entity_head_rotation(body: &[u8]) -> Result<(i32, f32), String> {
    check_id(body, 0x36, "entity head rotation")?;
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.varint()?;
    let head_yaw = cursor.u8()? as f32 * 360.0 / 256.0;
    Ok((entity_id, head_yaw))
}

/// Parse `Attach Entity` (0x3D).
pub fn parse_attach_entity(body: &[u8]) -> Result<(i32, i32, bool), String> {
    check_id(body, 0x3d, "attach entity")?;
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.i32()?;
    let vehicle_id = cursor.i32()?;
    let leash = cursor.bool()?;
    Ok((entity_id, vehicle_id, leash))
}

/// Parse `Set Passengers` (0x43).
pub fn parse_set_passengers(body: &[u8]) -> Result<(i32, Vec<i32>), String> {
    check_id(body, 0x43, "set passengers")?;
    let mut cursor = Cursor::new(&body[1..]);
    let vehicle_id = cursor.varint()?;
    let count = cursor.varint()?.max(0) as usize;
    let mut passengers = Vec::with_capacity(count.min(64));
    for _ in 0..count {
        passengers.push(cursor.varint()?);
    }
    Ok((vehicle_id, passengers))
}

/// Parse `Animation` (0x06).
pub fn parse_animation(body: &[u8]) -> Result<(i32, u8), String> {
    check_id(body, 0x06, "animation")?;
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.varint()?;
    let animation = cursor.u8()?;
    Ok((entity_id, animation))
}

/// Parse `Entity Velocity` (0x3E).
pub fn parse_entity_velocity(body: &[u8]) -> Result<(i32, f64, f64, f64), String> {
    check_id(body, 0x3e, "entity velocity")?;
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.varint()?;
    let vx = cursor.i16()? as f64 / 8000.0;
    let vy = cursor.i16()? as f64 / 8000.0;
    let vz = cursor.i16()? as f64 / 8000.0;
    Ok((entity_id, vx, vy, vz))
}

/// Parse `Collect Item` (0x4B).
pub fn parse_collect_item(body: &[u8]) -> Result<(i32, i32, i32), String> {
    check_id(body, 0x4b, "collect item")?;
    let mut cursor = Cursor::new(&body[1..]);
    let collected_entity_id = cursor.varint()?;
    let collector_entity_id = cursor.varint()?;
    let count = cursor.varint()?;
    Ok((collected_entity_id, collector_entity_id, count))
}

/// Parse `Entity Equipment` (0x3F).
pub fn parse_entity_equipment(body: &[u8]) -> Result<(i32, i32, Option<(i16, u8, i16)>), String> {
    check_id(body, 0x3f, "entity equipment")?;
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.varint()?;
    let slot = cursor.varint()?;
    let item = cursor.slot()?;
    Ok((entity_id, slot, item))
}

/// Parse `Entity Effect` (0x4F).
pub fn parse_entity_effect(body: &[u8]) -> Result<(i32, i8, i8, i32, bool), String> {
    check_id(body, 0x4f, "entity effect")?;
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.varint()?;
    let effect_id = cursor.u8()? as i8;
    let amplifier = cursor.u8()? as i8;
    let duration = cursor.varint()?;
    let flags = cursor.u8()?;
    Ok((entity_id, effect_id, amplifier, duration, (flags & 0x20) == 0))
}

/// Parse `Remove Entity Effect` (0x33).
pub fn parse_remove_entity_effect(body: &[u8]) -> Result<(i32, i8), String> {
    check_id(body, 0x33, "remove entity effect")?;
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.varint()?;
    let effect_id = cursor.u8()? as i8;
    Ok((entity_id, effect_id))
}

/// Parse `Named Sound Effect` (0x19).
pub fn parse_named_sound_effect(body: &[u8]) -> Result<(String, i32, f64, f64, f64, f32, f32), String> {
    check_id(body, 0x19, "named sound effect")?;
    let mut cursor = Cursor::new(&body[1..]);
    let name = cursor.string()?;
    let _category = cursor.varint()?;
    let x = cursor.i32()? as f64 / 8.0;
    let y = cursor.i32()? as f64 / 8.0;
    let z = cursor.i32()? as f64 / 8.0;
    let volume = cursor.f32()?;
    let pitch = cursor.f32()?;
    Ok((name, _category, x, y, z, volume, pitch))
}

/// Parse `Sound Effect` (0x49).
pub fn parse_sound_effect(body: &[u8]) -> Result<(i32, i32, f64, f64, f64, f32, f32), String> {
    check_id(body, 0x49, "sound effect")?;
    let mut cursor = Cursor::new(&body[1..]);
    let sound_id = cursor.varint()?;
    let category = cursor.varint()?;
    let x = cursor.i32()? as f64 / 8.0;
    let y = cursor.i32()? as f64 / 8.0;
    let z = cursor.i32()? as f64 / 8.0;
    let volume = cursor.f32()?;
    let pitch = cursor.f32()?;
    Ok((sound_id, category, x, y, z, volume, pitch))
}

/// Parse `Use Bed` (0x30).
pub fn parse_use_bed(body: &[u8]) -> Result<(i32, i32, i32, i32), String> {
    check_id(body, 0x30, "use bed")?;
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.varint()?;
    let (x, y, z) = read_position(&mut cursor)?;
    Ok((entity_id, x, y, z))
}

/// Parse `Camera` (0x39).
pub fn parse_camera(body: &[u8]) -> Result<i32, String> {
    check_id(body, 0x39, "camera")?;
    let mut cursor = Cursor::new(&body[1..]);
    Ok(cursor.varint()?)
}

/// Parse `Set Cooldown` (0x17).
pub fn parse_set_cooldown(body: &[u8]) -> Result<(i32, i32), String> {
    check_id(body, 0x17, "set cooldown")?;
    let mut cursor = Cursor::new(&body[1..]);
    let item_id = cursor.varint()?;
    let ticks = cursor.varint()?;
    Ok((item_id, ticks))
}

/// Parse `Player List Header/Footer` (0x4A).
pub fn parse_playerlist_header(body: &[u8]) -> Result<(String, String), String> {
    check_id(body, 0x4a, "playerlist header")?;
    let mut cursor = Cursor::new(&body[1..]);
    let header = cursor.string()?;
    let footer = cursor.string()?;
    Ok((header, footer))
}

/// Parse `Combat Event` (0x2D). Returns (event, duration, player_id, entity_id, message).
pub fn parse_combat_event(body: &[u8]) -> Result<(i32, i32, i32, i32, String), String> {
    check_id(body, 0x2d, "combat event")?;
    let mut cursor = Cursor::new(&body[1..]);
    let event = cursor.varint()?;
    let mut duration = 0;
    let mut player_id = 0;
    let mut entity_id = 0;
    let mut message = String::new();
    match event {
        1 => {
            duration = cursor.varint()?;
            entity_id = cursor.i32()?;
        }
        2 => {
            player_id = cursor.varint()?;
            entity_id = cursor.i32()?;
            message = cursor.string()?;
        }
        _ => {}
    }
    Ok((event, duration, player_id, entity_id, message))
}

/// Parse `Title` (0x48). Returns (action, text, fade_in, stay, fade_out).
pub fn parse_title(body: &[u8]) -> Result<(i32, String, i32, i32, i32), String> {
    check_id(body, 0x48, "title")?;
    let mut cursor = Cursor::new(&body[1..]);
    let action = cursor.varint()?;
    let mut text = String::new();
    let mut fade_in = 0;
    let mut stay = 0;
    let mut fade_out = 0;
    match action {
        0 | 1 | 2 => text = cursor.string()?,
        3 => {
            fade_in = cursor.i32()?;
            stay = cursor.i32()?;
            fade_out = cursor.i32()?;
        }
        _ => {}
    }
    Ok((action, text, fade_in, stay, fade_out))
}

/// Parse `World Border` (0x38). Returns (action, x, z, old_radius, new_radius, speed, portal_teleport_boundary, warning_time, warning_blocks).
pub fn parse_world_border(body: &[u8]) -> Result<(i32, f64, f64, f64, f64, i64, i32, i32, i32), String> {
    check_id(body, 0x38, "world border")?;
    let mut cursor = Cursor::new(&body[1..]);
    let action = cursor.varint()?;
    let mut x = 0.0f64;
    let mut z = 0.0f64;
    let mut old_radius = 0.0f64;
    let mut new_radius = 0.0f64;
    let mut speed: i64 = 0;
    let mut portal = 0i32;
    let mut warn_time = 0i32;
    let mut warn_blocks = 0i32;
    match action {
        0 => { new_radius = cursor.f64()?; }
        1 => { old_radius = cursor.f64()?; new_radius = cursor.f64()?; speed = cursor.varlong()?; }
        2 => { x = cursor.f64()?; z = cursor.f64()?; }
        3 => {
            x = cursor.f64()?; z = cursor.f64()?;
            old_radius = cursor.f64()?; new_radius = cursor.f64()?;
            speed = cursor.varlong()?;
            portal = cursor.varint()?;
            warn_time = cursor.varint()?;
            warn_blocks = cursor.varint()?;
        }
        4 => { warn_time = cursor.varint()?; }
        5 => { warn_blocks = cursor.varint()?; }
        _ => {}
    }
    Ok((action, x, z, old_radius, new_radius, speed, portal, warn_time, warn_blocks))
}

/// Parse `Open Window` (0x13).
pub fn parse_open_window(body: &[u8]) -> Result<(u8, String, String, u8), String> {
    check_id(body, 0x13, "open window")?;
    let mut cursor = Cursor::new(&body[1..]);
    let window_id = cursor.u8()?;
    let inventory_type = cursor.string()?;
    let title = cursor.string()?;
    let slot_count = cursor.u8()?;
    // entityId for EntityHorse is ignored for bounded parity.
    Ok((window_id, inventory_type, title, slot_count))
}

/// Parse `Close Window` (0x12).
pub fn parse_close_window(body: &[u8]) -> Result<u8, String> {
    check_id(body, 0x12, "close window")?;
    let mut cursor = Cursor::new(&body[1..]);
    Ok(cursor.u8()?)
}

/// Parse `Set Slot` (0x16).
pub fn parse_set_slot(body: &[u8]) -> Result<(i8, i16, Option<(i16, u8, i16)>), String> {
    check_id(body, 0x16, "set slot")?;
    let mut cursor = Cursor::new(&body[1..]);
    let window_id = cursor.u8()? as i8;
    let slot = cursor.i16()?;
    let item = cursor.slot()?;
    Ok((window_id, slot, item))
}

/// Parse `Window Items` (0x14). Returns (window_id, count) for bounded parity.
pub fn parse_window_items(body: &[u8]) -> Result<(u8, usize), String> {
    check_id(body, 0x14, "window items")?;
    let mut cursor = Cursor::new(&body[1..]);
    let window_id = cursor.u8()?;
    let count = cursor.i16()? as usize;
    for _ in 0..count {
        let _ = cursor.slot()?;
    }
    Ok((window_id, count))
}

/// Parse `Confirm Transaction` (0x11).
pub fn parse_confirm_transaction(body: &[u8]) -> Result<(i8, i16, bool), String> {
    check_id(body, 0x11, "confirm transaction")?;
    let mut cursor = Cursor::new(&body[1..]);
    let window_id = cursor.u8()? as i8;
    let action = cursor.i16()?;
    let accepted = cursor.bool()?;
    Ok((window_id, action, accepted))
}

/// Parse `Block Action` (0x0A).
pub fn parse_block_action(body: &[u8]) -> Result<(i32, i32, i32, u8, u8, i32), String> {
    check_id(body, 0x0a, "block action")?;
    let mut cursor = Cursor::new(&body[1..]);
    let (x, y, z) = read_position(&mut cursor)?;
    let byte1 = cursor.u8()?;
    let byte2 = cursor.u8()?;
    let block_id = cursor.varint()?;
    Ok((x, y, z, byte1, byte2, block_id))
}

/// Parse `Block Break Animation` (0x08).
pub fn parse_block_break_animation(body: &[u8]) -> Result<(i32, i32, i32, i32, i8), String> {
    check_id(body, 0x08, "block break animation")?;
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.varint()?;
    let (x, y, z) = read_position(&mut cursor)?;
    let stage = cursor.u8()? as i8;
    Ok((entity_id, x, y, z, stage))
}

/// Parse `Effect` / World Event (0x21).
pub fn parse_world_event(body: &[u8]) -> Result<(i32, i32, i32, i32, i32, bool), String> {
    check_id(body, 0x21, "world event")?;
    let mut cursor = Cursor::new(&body[1..]);
    let effect_id = cursor.i32()?;
    let (x, y, z) = read_position(&mut cursor)?;
    let data = cursor.i32()?;
    let global = cursor.bool()?;
    Ok((effect_id, x, y, z, data, global))
}

/// Parse `Explosion` (0x1C).
pub fn parse_explosion(body: &[u8]) -> Result<Explosion, String> {
    check_id(body, 0x1c, "explosion")?;
    let mut cursor = Cursor::new(&body[1..]);
    let x = cursor.f32()?;
    let y = cursor.f32()?;
    let z = cursor.f32()?;
    let strength = cursor.f32()?;
    let count = cursor.i32()?.max(0) as usize;
    let mut records = Vec::with_capacity(count.min(4096));
    for _ in 0..count {
        let record = cursor.take(3)?;
        records.push((record[0] as i8, record[1] as i8, record[2] as i8));
    }
    let motion = (cursor.f32()?, cursor.f32()?, cursor.f32()?);
    Ok(Explosion { x, y, z, strength, records, motion })
}

/// Parse `Window Property` (0x15).
pub fn parse_window_property(body: &[u8]) -> Result<(u8, i16, i16), String> {
    check_id(body, 0x15, "window property")?;
    let mut cursor = Cursor::new(&body[1..]);
    Ok((cursor.u8()?, cursor.i16()?, cursor.i16()?))
}

/// Parse `Boss Bar` (0x0C). Fields are only present for the matching action;
/// untouched fields stay at their neutral defaults so callers can merge updates.
pub fn parse_boss_bar(body: &[u8]) -> Result<BossBar, String> {
    check_id(body, 0x0c, "boss bar")?;
    let mut cursor = Cursor::new(&body[1..]);
    let uuid = cursor.uuid()?;
    let action = cursor.varint()?;
    let mut title = String::new();
    let mut health = 0.0f32;
    let mut color = 0i32;
    let mut division = 0i32;
    let mut flags = 0u8;
    match action {
        0 => {
            title = cursor.string()?;
            health = cursor.f32()?;
            color = cursor.varint()?;
            division = cursor.varint()?;
            flags = cursor.u8()?;
        }
        2 => {
            health = cursor.f32()?;
        }
        3 => {
            title = cursor.string()?;
        }
        4 => {
            color = cursor.varint()?;
            division = cursor.varint()?;
        }
        5 => {
            flags = cursor.u8()?;
        }
        _ => {}
    }
    Ok(BossBar { uuid, action, title, health, color, division, flags })
}

/// Parse `Particle` (0x22). Protocol 340 derives the trailing VarInt argument
/// count from the particle id: iconcrack (36) has two, blockcrack/blockdust/
/// fallingdust (37/38/46) have one, and every other particle has none.
pub fn parse_particle(body: &[u8]) -> Result<Particle, String> {
    check_id(body, 0x22, "particle")?;
    let mut cursor = Cursor::new(&body[1..]);
    let particle_id = cursor.i32()?;
    let long_distance = cursor.bool()?;
    let x = cursor.f32()?;
    let y = cursor.f32()?;
    let z = cursor.f32()?;
    let offset = (cursor.f32()?, cursor.f32()?, cursor.f32()?);
    let data = cursor.f32()?;
    let count = cursor.i32()?;
    let argument_count = match particle_id {
        36 => 2,
        37 | 38 | 46 => 1,
        _ => 0,
    };
    let mut arguments = Vec::with_capacity(argument_count);
    for _ in 0..argument_count {
        arguments.push(cursor.varint()?);
    }
    Ok(Particle { particle_id, long_distance, x, y, z, offset, data, count, arguments })
}

/// Parse `Entity Properties` (0x4E). Attribute keys and modifier UUIDs are kept
/// verbatim; gameplay effects are not simulated here.
pub fn parse_entity_properties(body: &[u8]) -> Result<EntityProperties, String> {
    check_id(body, 0x4e, "entity properties")?;
    let mut cursor = Cursor::new(&body[1..]);
    let entity_id = cursor.varint()?;
    let count = cursor.i32()?.max(0) as usize;
    let mut properties = Vec::with_capacity(count.min(256));
    for _ in 0..count {
        let key = cursor.string()?;
        let value = cursor.f64()?;
        let modifier_count = cursor.varint()?.max(0) as usize;
        let mut modifiers = Vec::with_capacity(modifier_count.min(256));
        for _ in 0..modifier_count {
            let uuid = cursor.uuid()?;
            let amount = cursor.f64()?;
            let operation = cursor.u8()? as i8;
            modifiers.push(EntityModifier { uuid, amount, operation });
        }
        properties.push(EntityProperty { key, value, modifiers });
    }
    Ok(EntityProperties { entity_id, properties })
}

/// Parse `Vehicle Move` (0x29, clientbound): absolute vehicle position and look.
pub fn parse_vehicle_move(body: &[u8]) -> Result<VehicleMove, String> {
    check_id(body, 0x29, "vehicle move")?;
    let mut cursor = Cursor::new(&body[1..]);
    let x = cursor.f64()?;
    let y = cursor.f64()?;
    let z = cursor.f64()?;
    let yaw = cursor.f32()?;
    let pitch = cursor.f32()?;
    Ok(VehicleMove { x, y, z, yaw, pitch })
}

/// Parse play-state `Disconnect` (0x1A).
pub fn parse_play_disconnect(body: &[u8]) -> Result<String, String> {
    check_id(body, 0x1a, "disconnect")?;
    let mut cursor = Cursor::new(&body[1..]);
    cursor.string()
}

/// Encode a serverbound `Teleport Confirm` (0x00).
pub fn teleport_confirm(id: i32) -> Vec<u8> {
    let mut out = vec![0x00];
    out.extend_from_slice(&crate::network::encode_varint(id));
    out
}

/// Encode a serverbound `Keep Alive` (0x0B).
pub fn keep_alive_reply(id: i64) -> Vec<u8> {
    let mut out = vec![0x0b];
    out.extend_from_slice(&id.to_be_bytes());
    out
}

/// Encode a serverbound `Player Position And Look` (0x0E). The renderer passes
/// eye coordinates; protocol 340 expects feet coordinates.
pub fn player_position_packet(x: f64, eye_y: f64, z: f64, yaw: f32, pitch: f32, on_ground: bool) -> Vec<u8> {
    let mut out = vec![0x0e];
    out.extend_from_slice(&x.to_be_bytes());
    out.extend_from_slice(&(eye_y - 1.62).to_be_bytes());
    out.extend_from_slice(&z.to_be_bytes());
    out.extend_from_slice(&yaw.to_be_bytes());
    out.extend_from_slice(&pitch.to_be_bytes());
    out.push(on_ground as u8);
    out
}

/// Deterministic protocol-340 chunk packet used by codec and live-session
/// tests. Kept next to the parser so both suites agree on the wire layout.
#[cfg(test)]
pub fn test_chunk_packet(bits: u8, palette: &[i32], dimension: i32) -> Vec<u8> {
    let effective = if bits <= 4 { 4 } else { bits } as usize;
    let mut data = Vec::new();
    data.push(bits);
    data.extend_from_slice(&crate::network::encode_varint(palette.len() as i32));
    for state in palette {
        data.extend_from_slice(&crate::network::encode_varint(*state));
    }
    let longs = 64 * effective;
    data.extend_from_slice(&crate::network::encode_varint(longs as i32));
    let mut blocks = vec![0u8; longs * 8];
    for (index, value) in if bits <= 4 { [(0usize, 1u64), (1, 2)] } else { [(0, 0x11), (1, 0x20)] } {
        let bit = index * effective;
        let first = bit / 64;
        let shift = (bit % 64) as u32;
        let mut current = u64::from_be_bytes(blocks[first * 8..first * 8 + 8].try_into().unwrap());
        current |= value << shift;
        blocks[first * 8..first * 8 + 8].copy_from_slice(&current.to_be_bytes());
        if shift as usize + effective > 64 {
            let next = first + 1;
            let mut other = u64::from_be_bytes(blocks[next * 8..next * 8 + 8].try_into().unwrap());
            other |= value >> (64 - shift);
            blocks[next * 8..next * 8 + 8].copy_from_slice(&other.to_be_bytes());
        }
    }
    data.extend_from_slice(&blocks);
    data.extend_from_slice(&[0xff; 2048]); // block light
    if dimension == 0 {
        data.extend_from_slice(&[0xff; 2048]); // sky light
    }
    let mut biomes = vec![7u8; 256];
    biomes[0] = 5;
    data.extend_from_slice(&biomes);

    let mut body = vec![PLAY];
    body.extend_from_slice(&3i32.to_be_bytes());
    body.extend_from_slice(&(-4i32).to_be_bytes());
    body.push(1); // ground-up continuous
    body.extend_from_slice(&crate::network::encode_varint(1)); // section 0
    body.extend_from_slice(&crate::network::encode_varint(data.len() as i32));
    body.extend_from_slice(&data);
    body.extend_from_slice(&crate::network::encode_varint(0)); // no block entities
    body
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::network::encode_varint;

    fn put_position(out: &mut Vec<u8>, x: i64, y: i64, z: i64) {
        let packed = ((x & 0x03ff_ffff) as u64) << 38
            | ((y & 0x0fff) as u64) << 26
            | (z & 0x03ff_ffff) as u64;
        out.extend_from_slice(&(packed as i64).to_be_bytes());
    }

    #[test]
    fn chunk_data_decodes_palette_and_light() {
        let parsed = parse_chunk_data(&test_chunk_packet(4, &[0, 0x11, 0x20], 0), 0).expect("chunk");
        assert_eq!(parsed.chunk.x, 3);
        assert_eq!(parsed.chunk.z, -4);
        assert_eq!(parsed.chunk.get_block(0, 0, 0), 0x11);
        assert_eq!(parsed.chunk.get_block(1, 0, 0), 0x20);
        assert_eq!(parsed.chunk.get_block(2, 0, 0), 0);
        assert_eq!(parsed.chunk.light_at(1, 0, 0), (15, 15));
        assert_eq!(parsed.chunk.biomes[0], 5);
        assert_eq!(parsed.chunk.height_map[0], 1);
        assert!(parsed.block_entities.is_empty());
    }

    #[test]
    fn chunk_data_keeps_block_entity_nbt() {
        use crate::save::{write_nbt, Nbt};
        use std::collections::BTreeMap;

        let tag = Nbt::Compound(BTreeMap::from([
            ("id".to_owned(), Nbt::String("minecraft:sign".to_owned())),
            ("x".to_owned(), Nbt::Int(48)),
            ("y".to_owned(), Nbt::Int(64)),
            ("z".to_owned(), Nbt::Int(-60)),
            ("MegaCraftCustom".to_owned(), Nbt::Byte(7)),
        ]));
        let payload = write_nbt("", &tag);
        let mut packet = test_chunk_packet(4, &[0, 0x11, 0x20], 0);
        packet.pop(); // trailing varint 0 from the shared helper
        packet.extend_from_slice(&encode_varint(1));
        packet.extend_from_slice(&encode_varint(payload.len() as i32));
        packet.extend_from_slice(&payload);

        let parsed = parse_chunk_data(&packet, 0).expect("chunk with tile entity");
        assert_eq!(parsed.block_entities.len(), 1);
        let (x, y, z, nbt) = &parsed.block_entities[0];
        assert_eq!((*x, *y, *z), (48, 64, -60));
        assert_eq!(nbt.get("id").and_then(Nbt::as_str), Some("minecraft:sign"));
        assert_eq!(nbt.get("MegaCraftCustom"), Some(&Nbt::Byte(7)));
    }

    #[test]
    fn chunk_data_decodes_direct_palette() {
        let parsed = parse_chunk_data(&test_chunk_packet(13, &[], 0), 0).expect("direct chunk");
        assert_eq!(parsed.chunk.get_block(0, 0, 0), 0x11);
        assert_eq!(parsed.chunk.get_block(1, 0, 0), 0x20);
    }

    #[test]
    fn chunk_data_rejects_malformed_sections() {
        let mut packet = test_chunk_packet(4, &[0, 0x11, 0x20], 0);
        // Byte 13 is the first section's Bits Per Block field.
        packet[13] = 0;
        assert!(parse_chunk_data(&packet, 0).is_err());
        assert!(parse_chunk_data(&[PLAY, 0], 0).is_err());
    }

    #[test]
    fn update_block_entity_decodes_position_action_and_nbt() {
        use crate::save::{write_nbt, Nbt};
        use std::collections::BTreeMap;

        let tag = Nbt::Compound(BTreeMap::from([
            ("id".to_owned(), Nbt::String("minecraft:chest".to_owned())),
            ("x".to_owned(), Nbt::Int(9)),
            ("y".to_owned(), Nbt::Int(64)),
            ("z".to_owned(), Nbt::Int(-2)),
            ("Custom".to_owned(), Nbt::Int(1)),
        ]));
        let mut body = vec![0x09];
        put_position(&mut body, 9, 64, -2);
        body.push(1);
        body.extend_from_slice(&write_nbt("", &tag));

        let (x, y, z, action, parsed) = parse_update_block_entity(&body).expect("update block entity");
        assert_eq!((x, y, z, action), (9, 64, -2, 1));
        assert_eq!(parsed.get("id").and_then(Nbt::as_str), Some("minecraft:chest"));
        assert_eq!(parsed.get("Custom"), Some(&Nbt::Int(1)));
    }

    #[test]
    fn player_list_decodes_protocol_340_add_and_remove() {
        let mut add = vec![0x2e];
        add.extend_from_slice(&encode_varint(0));
        add.extend_from_slice(&encode_varint(1));
        add.extend_from_slice(&[0u8; 16]);
        add.extend_from_slice(&encode_varint(3));
        add.extend_from_slice(b"Bob");
        add.extend_from_slice(&encode_varint(0)); // properties
        add.extend_from_slice(&encode_varint(0)); // gamemode
        add.extend_from_slice(&encode_varint(24)); // ping
        add.push(0); // no display name
        assert_eq!(
            parse_player_list(&add, 340).expect("add"),
            PlayerListDelta { joined: vec!["Bob".to_owned()], left: Vec::new() }
        );

        let mut remove = vec![0x2e];
        remove.extend_from_slice(&encode_varint(4));
        remove.extend_from_slice(&encode_varint(1));
        remove.extend_from_slice(&[7u8; 16]);
        assert_eq!(
            parse_player_list(&remove, 340).expect("remove"),
            PlayerListDelta { joined: Vec::new(), left: vec!["07070707070707070707070707070707".to_owned()] }
        );
    }

    #[test]
    fn spawn_position_difficulty_and_abilities_decode() {
        let mut spawn = vec![0x46];
        put_position(&mut spawn, 12, 64, -9);
        assert_eq!(parse_spawn_position(&spawn).expect("spawn"), (12, 64, -9));

        let difficulty = vec![0x0d, 2];
        assert_eq!(parse_server_difficulty(&difficulty).expect("difficulty"), 2);

        let mut abilities = vec![0x2c, 0x05];
        abilities.extend_from_slice(&0.05f32.to_bits().to_be_bytes());
        abilities.extend_from_slice(&0.1f32.to_bits().to_be_bytes());
        let (flags, fly, fov) = parse_player_abilities(&abilities).expect("abilities");
        assert_eq!(flags, 0x05);
        assert!((fly - 0.05).abs() < 0.0001);
        assert!((fov - 0.1).abs() < 0.0001);
    }

    #[test]
    fn position_and_block_change_use_packed_coordinates() {
        let mut body = vec![0x0b];
        put_position(&mut body, 17, -3, -9);
        body.extend_from_slice(&encode_varint(0x51));
        assert_eq!(
            parse_block_change(&body).expect("change"),
            BlockChange { x: 17, y: -3, z: -9, state: 0x51 }
        );
    }

    #[test]
    fn player_position_resolves_relative_flags() {
        let mut body = vec![0x2f];
        body.extend_from_slice(&1.0f64.to_be_bytes());
        body.extend_from_slice(&2.0f64.to_be_bytes());
        body.extend_from_slice(&3.0f64.to_be_bytes());
        body.extend_from_slice(&10.0f32.to_be_bytes());
        body.extend_from_slice(&20.0f32.to_be_bytes());
        body.push(0x1f);
        body.extend_from_slice(&encode_varint(9));
        let parsed = parse_player_position(&body, Some((100.0, 200.0, 300.0, 180.0, -10.0)))
            .expect("position");
        assert_eq!((parsed.x, parsed.y, parsed.z), (101.0, 202.0, 303.0));
        assert_eq!((parsed.yaw, parsed.pitch), (190.0, 10.0));
        assert_eq!(parsed.teleport_id, 9);
    }

    #[test]
    fn keepalive_time_and_destroy_packets_decode() {
        let mut keep = vec![0x1f];
        keep.extend_from_slice(&55i64.to_be_bytes());
        assert_eq!(parse_keep_alive(&keep).expect("keep alive"), 55);
        let mut time = vec![0x47];
        time.extend_from_slice(&1000i64.to_be_bytes());
        time.extend_from_slice(&6000i64.to_be_bytes());
        assert_eq!(parse_time_update(&time).expect("time"), (1000, 6000));
        let mut destroy = vec![0x32];
        destroy.extend_from_slice(&encode_varint(2));
        destroy.extend_from_slice(&encode_varint(7));
        destroy.extend_from_slice(&encode_varint(9));
        assert_eq!(parse_destroy_entities(&destroy).expect("destroy"), vec![7, 9]);
    }

    #[test]
    fn health_respawn_held_item_and_experience_decode() {
        let mut health = vec![0x41];
        health.extend_from_slice(&18.5f32.to_be_bytes());
        health.extend_from_slice(&encode_varint(17));
        health.extend_from_slice(&4.2f32.to_be_bytes());
        let (h, food, sat) = parse_update_health(&health).expect("health");
        assert!((h - 18.5).abs() < 0.0001);
        assert_eq!(food, 17);
        assert!((sat - 4.2).abs() < 0.0001);

        let mut respawn = vec![0x35];
        respawn.extend_from_slice(&(-1i32).to_be_bytes());
        respawn.push(2); // difficulty
        respawn.push(1); // gamemode
        respawn.extend_from_slice(&encode_varint("default".len() as i32));
        respawn.extend_from_slice(b"default");
        let (dim, diff, gm, level_type) = parse_respawn(&respawn).expect("respawn");
        assert_eq!((dim, diff, gm), (-1, 2, 1));
        assert_eq!(level_type, "default");

        let held = vec![0x3a, 4u8 as i8 as u8];
        assert_eq!(parse_held_item_change(&held).expect("held"), 4);

        let mut xp = vec![0x40];
        xp.extend_from_slice(&0.5f32.to_be_bytes());
        xp.extend_from_slice(&encode_varint(12));
        xp.extend_from_slice(&encode_varint(345));
        let (bar, level, total) = parse_set_experience(&xp).expect("xp");
        assert!((bar - 0.5).abs() < 0.0001);
        assert_eq!(level, 12);
        assert_eq!(total, 345);
    }

    #[test]
    fn entity_status_and_game_state_decode() {
        let mut status = vec![0x1b];
        status.extend_from_slice(&42i32.to_be_bytes());
        status.push(2); // entity status byte
        assert_eq!(parse_entity_status(&status).expect("status"), (42, 2));

        let mut state = vec![0x1e];
        state.push(3); // change gamemode reason
        state.extend_from_slice(&1.0f32.to_be_bytes());
        let (reason, value) = parse_change_game_state(&state).expect("state");
        assert_eq!(reason, 3);
        assert!((value - 1.0).abs() < 0.0001);
    }

    #[test]
    fn entity_head_attach_and_passengers_decode() {
        let mut head = vec![0x36];
        head.extend_from_slice(&encode_varint(7));
        head.push(64); // 90 degrees
        let (id, yaw) = parse_entity_head_rotation(&head).expect("head");
        assert_eq!(id, 7);
        assert!((yaw - 90.0).abs() < 0.01);

        let mut attach = vec![0x3d];
        attach.extend_from_slice(&5i32.to_be_bytes());
        attach.extend_from_slice(&9i32.to_be_bytes());
        attach.push(1);
        assert_eq!(parse_attach_entity(&attach).expect("attach"), (5, 9, true));

        let mut passengers = vec![0x43];
        passengers.extend_from_slice(&encode_varint(10));
        passengers.extend_from_slice(&encode_varint(2));
        passengers.extend_from_slice(&encode_varint(11));
        passengers.extend_from_slice(&encode_varint(12));
        let (vehicle, list) = parse_set_passengers(&passengers).expect("passengers");
        assert_eq!(vehicle, 10);
        assert_eq!(list, vec![11, 12]);
    }

    #[test]
    fn animation_velocity_and_collect_decode() {
        let mut anim = vec![0x06];
        anim.extend_from_slice(&encode_varint(3));
        anim.push(1);
        assert_eq!(parse_animation(&anim).expect("anim"), (3, 1));

        let mut vel = vec![0x3e];
        vel.extend_from_slice(&encode_varint(4));
        vel.extend_from_slice(&8000i16.to_be_bytes());
        vel.extend_from_slice(&(-4000i16).to_be_bytes());
        vel.extend_from_slice(&0i16.to_be_bytes());
        let (id, vx, vy, vz) = parse_entity_velocity(&vel).expect("vel");
        assert_eq!(id, 4);
        assert!((vx - 1.0).abs() < 0.0001);
        assert!((vy + 0.5).abs() < 0.0001);
        assert!(vz.abs() < 0.0001);

        let mut collect = vec![0x4b];
        collect.extend_from_slice(&encode_varint(20));
        collect.extend_from_slice(&encode_varint(21));
        collect.extend_from_slice(&encode_varint(3));
        assert_eq!(parse_collect_item(&collect).expect("collect"), (20, 21, 3));
    }

    #[test]
    fn equipment_effect_and_sound_decode() {
        let mut equip = vec![0x3f];
        equip.extend_from_slice(&encode_varint(5));
        equip.extend_from_slice(&encode_varint(0));
        equip.extend_from_slice(&1i16.to_be_bytes()); // stone
        equip.push(2); // count
        equip.extend_from_slice(&0i16.to_be_bytes()); // damage
        equip.push(0); // no nbt
        let (id, slot, item) = parse_entity_equipment(&equip).expect("equip");
        assert_eq!(id, 5);
        assert_eq!(slot, 0);
        assert_eq!(item, Some((1, 2, 0)));

        let mut effect = vec![0x4f];
        effect.extend_from_slice(&encode_varint(5));
        effect.push(1); // speed
        effect.push(2); // amplifier
        effect.extend_from_slice(&encode_varint(200));
        effect.push(0); // particles visible
        let (id, eff, amp, dur, show) = parse_entity_effect(&effect).expect("effect");
        assert_eq!((id, eff, amp, dur, show), (5, 1, 2, 200, true));

        let mut remove = vec![0x33];
        remove.extend_from_slice(&encode_varint(5));
        remove.push(1);
        assert_eq!(parse_remove_entity_effect(&remove).expect("remove"), (5, 1));

        let mut sound = vec![0x19];
        sound.extend_from_slice(&encode_varint("minecraft:block.stone.break".len() as i32));
        sound.extend_from_slice(b"minecraft:block.stone.break");
        sound.extend_from_slice(&encode_varint(0));
        sound.extend_from_slice(&(8i32 * 8).to_be_bytes());
        sound.extend_from_slice(&(64i32 * 8).to_be_bytes());
        sound.extend_from_slice(&(8i32 * 8).to_be_bytes());
        sound.extend_from_slice(&1.0f32.to_be_bytes());
        sound.extend_from_slice(&1.0f32.to_be_bytes());
        let (name, _cat, x, y, z, vol, pitch) = parse_named_sound_effect(&sound).expect("sound");
        assert_eq!(name, "minecraft:block.stone.break");
        assert!((x - 8.0).abs() < 0.001);
        assert!((y - 64.0).abs() < 0.001);
        assert!((z - 8.0).abs() < 0.001);
        assert!((vol - 1.0).abs() < 0.001);
        assert!((pitch - 1.0).abs() < 0.001);
    }

    #[test]
    fn use_bed_and_camera_decode() {
        let mut bed = vec![0x30];
        bed.extend_from_slice(&encode_varint(7));
        bed.extend_from_slice(&encode_position(1, 64, -2));
        assert_eq!(parse_use_bed(&bed).expect("bed"), (7, 1, 64, -2));

        let mut cam = vec![0x39];
        cam.extend_from_slice(&encode_varint(42));
        assert_eq!(parse_camera(&cam).expect("cam"), 42);
    }

    #[test]
    fn cooldown_header_and_combat_decode() {
        let mut cd = vec![0x17];
        cd.extend_from_slice(&encode_varint(100));
        cd.extend_from_slice(&encode_varint(20));
        assert_eq!(parse_set_cooldown(&cd).expect("cd"), (100, 20));

        let mut hdr = vec![0x4a];
        hdr.extend_from_slice(&encode_varint("hi".len() as i32));
        hdr.extend_from_slice(b"hi");
        hdr.extend_from_slice(&encode_varint("bye".len() as i32));
        hdr.extend_from_slice(b"bye");
        assert_eq!(parse_playerlist_header(&hdr).expect("hdr"), ("hi".into(), "bye".into()));

        let mut combat = vec![0x2d];
        combat.extend_from_slice(&encode_varint(2));
        combat.extend_from_slice(&encode_varint(5)); // player id
        combat.extend_from_slice(&7i32.to_be_bytes()); // entity id
        combat.extend_from_slice(&encode_varint("dead".len() as i32));
        combat.extend_from_slice(b"dead");
        let (event, dur, pid, eid, msg) = parse_combat_event(&combat).expect("combat");
        assert_eq!((event, dur, pid, eid, msg.as_str()), (2, 0, 5, 7, "dead"));
    }

    #[test]
    fn title_and_world_border_decode() {
        let mut title = vec![0x48];
        title.extend_from_slice(&encode_varint(0)); // set title
        title.extend_from_slice(&encode_varint("Hello".len() as i32));
        title.extend_from_slice(b"Hello");
        let (action, text, _, _, _) = parse_title(&title).expect("title");
        assert_eq!((action, text.as_str()), (0, "Hello"));

        let mut border = vec![0x38];
        border.extend_from_slice(&encode_varint(0)); // set size
        border.extend_from_slice(&100.0f64.to_be_bytes());
        let (action, _x, _z, _old, new_r, _speed, _portal, _wt, _wb) = parse_world_border(&border).expect("border");
        assert_eq!(action, 0);
        assert!((new_r - 100.0).abs() < 0.001);
    }

    #[test]
    fn window_packets_decode() {
        let mut open = vec![0x13, 1u8];
        open.extend_from_slice(&encode_varint("minecraft:chest".len() as i32));
        open.extend_from_slice(b"minecraft:chest");
        open.extend_from_slice(&encode_varint("Chest".len() as i32));
        open.extend_from_slice(b"Chest");
        open.push(27);
        let (wid, inv, title, slots) = parse_open_window(&open).expect("open");
        assert_eq!((wid, inv.as_str(), title.as_str(), slots), (1, "minecraft:chest", "Chest", 27));

        let close = vec![0x12, 1u8];
        assert_eq!(parse_close_window(&close).expect("close"), 1);

        let mut set = vec![0x16, 1u8];
        set.extend_from_slice(&0i16.to_be_bytes());
        set.extend_from_slice(&1i16.to_be_bytes());
        set.push(1);
        set.extend_from_slice(&0i16.to_be_bytes());
        set.push(0);
        let (wid, slot, item) = parse_set_slot(&set).expect("set");
        assert_eq!((wid, slot, item), (1, 0, Some((1, 1, 0))));

        let mut items = vec![0x14, 1u8];
        items.extend_from_slice(&1i16.to_be_bytes());
        items.extend_from_slice(&(-1i16).to_be_bytes());
        let (wid, count) = parse_window_items(&items).expect("items");
        assert_eq!((wid, count), (1, 1));

        let mut confirm = vec![0x11, 1u8];
        confirm.extend_from_slice(&2i16.to_be_bytes());
        confirm.push(1);
        assert_eq!(parse_confirm_transaction(&confirm).expect("confirm"), (1, 2, true));
    }

    #[test]
    fn block_action_decode() {
        let mut pkt = vec![0x0a];
        pkt.extend_from_slice(&encode_position(1, 64, 2));
        pkt.push(1); // byte1
        pkt.push(2); // byte2
        pkt.extend_from_slice(&encode_varint(25)); // note block id
        let (x, y, z, b1, b2, id) = parse_block_action(&pkt).expect("block action");
        assert_eq!((x, y, z, b1, b2, id), (1, 64, 2, 1, 2, 25));
    }

    #[test]
    fn block_break_animation_and_world_event_decode() {
        let mut brk = vec![0x08];
        brk.extend_from_slice(&encode_varint(5));
        brk.extend_from_slice(&encode_position(10, 64, 10));
        brk.push(3i8 as u8);
        let (eid, x, y, z, stage) = parse_block_break_animation(&brk).expect("break");
        assert_eq!((eid, x, y, z, stage), (5, 10, 64, 10, 3));

        let mut evt = vec![0x21];
        evt.extend_from_slice(&2001i32.to_be_bytes());
        evt.extend_from_slice(&encode_position(1, 2, 3));
        evt.extend_from_slice(&12i32.to_be_bytes());
        evt.push(1);
        let (effect, x, y, z, data, global) = parse_world_event(&evt).expect("event");
        assert_eq!((effect, x, y, z, data, global), (2001, 1, 2, 3, 12, true));
    }

    #[test]
    fn play_disconnect_decode() {
        let mut pkt = vec![0x1a];
        pkt.extend_from_slice(&encode_varint("bye".len() as i32));
        pkt.extend_from_slice(b"bye");
        assert_eq!(parse_play_disconnect(&pkt).expect("dc"), "bye");
    }

    #[test]
    fn spawn_object_orb_global_and_painting_decode() {
        let mut object = vec![0x00];
        object.extend_from_slice(&encode_varint(7));
        object.extend(0..16u8);
        object.push(2); // object type
        object.extend_from_slice(&1.5f64.to_be_bytes());
        object.extend_from_slice(&2.5f64.to_be_bytes());
        object.extend_from_slice(&3.5f64.to_be_bytes());
        object.push(64); // pitch
        object.push(128); // yaw
        object.extend_from_slice(&0i32.to_be_bytes());
        let spawned = parse_spawn_object(&object).expect("object");
        assert_eq!(spawned.id, 7);
        assert_eq!(spawned.kind, "object:2");
        assert_eq!((spawned.x, spawned.y, spawned.z), (1.5, 2.5, 3.5));
        assert!((spawned.yaw - 180.0).abs() < 0.001);
        assert!((spawned.pitch + 90.0).abs() < 0.001);

        let mut orb = vec![0x01];
        orb.extend_from_slice(&encode_varint(8));
        orb.extend_from_slice(&4.0f64.to_be_bytes());
        orb.extend_from_slice(&5.0f64.to_be_bytes());
        orb.extend_from_slice(&6.0f64.to_be_bytes());
        orb.extend_from_slice(&3i16.to_be_bytes());
        let orb = parse_spawn_experience_orb(&orb).expect("orb");
        assert_eq!(orb.kind, "xp_orb");
        assert_eq!((orb.x, orb.y, orb.z), (4.0, 5.0, 6.0));

        let mut global = vec![0x02];
        global.extend_from_slice(&encode_varint(9));
        global.push(1); // lightning bolt
        global.extend_from_slice(&7.0f64.to_be_bytes());
        global.extend_from_slice(&8.0f64.to_be_bytes());
        global.extend_from_slice(&9.0f64.to_be_bytes());
        let global = parse_spawn_global_entity(&global).expect("global");
        assert_eq!(global.kind, "global:1");

        let mut painting = vec![0x04];
        painting.extend_from_slice(&encode_varint(10));
        painting.extend(0..16u8);
        painting.extend_from_slice(&encode_varint(5));
        painting.extend_from_slice(b"kebab");
        painting.extend_from_slice(&encode_position(11, 12, 13));
        painting.push(2); // north
        let painting = parse_spawn_painting(&painting).expect("painting");
        assert_eq!(painting.kind, "painting:kebab");
        assert_eq!((painting.x, painting.y, painting.z), (11.5, 12.5, 13.5));
        assert!((painting.yaw - 180.0).abs() < 0.001);
    }

    #[test]
    fn explosion_and_window_property_decode() {
        let mut explosion = vec![0x1c];
        explosion.extend_from_slice(&1.0f32.to_be_bytes());
        explosion.extend_from_slice(&2.0f32.to_be_bytes());
        explosion.extend_from_slice(&3.0f32.to_be_bytes());
        explosion.extend_from_slice(&4.0f32.to_be_bytes());
        explosion.extend_from_slice(&2i32.to_be_bytes());
        explosion.extend_from_slice(&[0, 1, 255, 10, 20, 30]);
        explosion.extend_from_slice(&0.5f32.to_be_bytes());
        explosion.extend_from_slice(&0.25f32.to_be_bytes());
        explosion.extend_from_slice(&0.125f32.to_be_bytes());
        let explosion = parse_explosion(&explosion).expect("explosion");
        assert_eq!((explosion.x, explosion.y, explosion.z, explosion.strength), (1.0, 2.0, 3.0, 4.0));
        assert_eq!(explosion.records, vec![(0, 1, -1), (10, 20, 30)]);
        assert_eq!(explosion.motion, (0.5, 0.25, 0.125));

        let mut property = vec![0x15];
        property.push(2);
        property.extend_from_slice(&3i16.to_be_bytes());
        property.extend_from_slice(&300i16.to_be_bytes());
        assert_eq!(parse_window_property(&property).expect("property"), (2, 3, 300));
    }

    #[test]
    fn boss_bar_particle_properties_and_vehicle_decode() {
        let mut boss = vec![0x0c];
        boss.extend(0..16u8);
        boss.extend_from_slice(&encode_varint(0));
        boss.extend_from_slice(&encode_varint(4));
        boss.extend_from_slice(b"Boss");
        boss.extend_from_slice(&0.75f32.to_be_bytes());
        boss.extend_from_slice(&encode_varint(2));
        boss.extend_from_slice(&encode_varint(1));
        boss.push(0x01);
        let boss = parse_boss_bar(&boss).expect("boss bar");
        assert_eq!(boss.action, 0);
        assert_eq!(boss.uuid, "000102030405060708090a0b0c0d0e0f");
        assert_eq!(boss.title, "Boss");
        assert!((boss.health - 0.75).abs() < 0.001);
        assert_eq!((boss.color, boss.division, boss.flags), (2, 1, 1));

        let mut health = vec![0x0c];
        health.extend(0..16u8);
        health.extend_from_slice(&encode_varint(2));
        health.extend_from_slice(&0.5f32.to_be_bytes());
        let health = parse_boss_bar(&health).expect("boss health");
        assert_eq!(health.action, 2);
        assert!((health.health - 0.5).abs() < 0.001);
        assert!(health.title.is_empty());

        let mut particle = vec![0x22];
        particle.extend_from_slice(&36i32.to_be_bytes());
        particle.push(1);
        particle.extend_from_slice(&1.0f32.to_be_bytes());
        particle.extend_from_slice(&2.0f32.to_be_bytes());
        particle.extend_from_slice(&3.0f32.to_be_bytes());
        particle.extend_from_slice(&0.1f32.to_be_bytes());
        particle.extend_from_slice(&0.2f32.to_be_bytes());
        particle.extend_from_slice(&0.3f32.to_be_bytes());
        particle.extend_from_slice(&0.4f32.to_be_bytes());
        particle.extend_from_slice(&8i32.to_be_bytes());
        particle.extend_from_slice(&encode_varint(5));
        particle.extend_from_slice(&encode_varint(9));
        let particle = parse_particle(&particle).expect("particle");
        assert_eq!(particle.particle_id, 36);
        assert!(particle.long_distance);
        assert_eq!((particle.x, particle.y, particle.z), (1.0, 2.0, 3.0));
        assert_eq!(particle.offset, (0.1, 0.2, 0.3));
        assert_eq!(particle.count, 8);
        assert_eq!(particle.arguments, vec![5, 9]);

        let mut plain = vec![0x22];
        plain.extend_from_slice(&0i32.to_be_bytes());
        plain.push(0);
        plain.extend_from_slice(&[0u8; 28]);
        plain.extend_from_slice(&4i32.to_be_bytes());
        let plain = parse_particle(&plain).expect("plain particle");
        assert!(plain.arguments.is_empty());

        let mut props = vec![0x4e];
        props.extend_from_slice(&encode_varint(12));
        props.extend_from_slice(&1i32.to_be_bytes());
        props.extend_from_slice(&encode_varint(17));
        props.extend_from_slice(b"generic.maxHealth");
        props.extend_from_slice(&20.0f64.to_be_bytes());
        props.extend_from_slice(&encode_varint(1));
        props.extend(0..16u8);
        props.extend_from_slice(&4.0f64.to_be_bytes());
        props.push(0);
        let props = parse_entity_properties(&props).expect("entity properties");
        assert_eq!(props.entity_id, 12);
        assert_eq!(props.properties.len(), 1);
        assert_eq!(props.properties[0].key, "generic.maxHealth");
        assert_eq!(props.properties[0].value, 20.0);
        assert_eq!(props.properties[0].modifiers.len(), 1);
        assert_eq!(props.properties[0].modifiers[0].amount, 4.0);
        assert_eq!(props.properties[0].modifiers[0].operation, 0);

        let mut vehicle = vec![0x29];
        vehicle.extend_from_slice(&10.5f64.to_be_bytes());
        vehicle.extend_from_slice(&64.0f64.to_be_bytes());
        vehicle.extend_from_slice(&(-3.25f64).to_be_bytes());
        vehicle.extend_from_slice(&90.0f32.to_be_bytes());
        vehicle.extend_from_slice(&(-15.0f32).to_be_bytes());
        let vehicle = parse_vehicle_move(&vehicle).expect("vehicle move");
        assert_eq!((vehicle.x, vehicle.y, vehicle.z), (10.5, 64.0, -3.25));
        assert_eq!((vehicle.yaw, vehicle.pitch), (90.0, -15.0));
    }
}

















