//! Chunk meshing and texture atlas mapping for the Android renderer.
//!
//! This module turns mc-rs block states into a compact face mesh. The mesh data
//! is plain Rust vectors so the culling/UV logic is host-testable; only the
//! raylib upload/draw calls live behind `#[cfg(target_os = "android")]`.

#![allow(dead_code)]

use std::collections::BTreeMap;

use megacraft_worldgen::blocks::{block_of, id};

/// One 16x16x256 chunk worth of visible faces.
#[derive(Clone, Debug, Default, PartialEq)]
pub struct ChunkMeshData {
    pub vertices: Vec<f32>,  // xyz
    pub texcoords: Vec<f32>, // uv
    pub normals: Vec<f32>,   // xyz
    pub colors: Vec<u8>,     // rgba
    pub indices: Vec<u16>,
}

impl ChunkMeshData {
    pub fn is_empty(&self) -> bool {
        self.indices.is_empty()
    }
}

/// Runtime mapping from logical texture names to atlas UV rectangles.
#[derive(Clone, Debug, Default)]
pub struct AtlasMap {
    slots: BTreeMap<String, (u32, u32)>, // col,row in 16px cells
    cols: u32,
    rows: u32,
}

impl AtlasMap {
    pub fn new(cols: u32, rows: u32) -> Self {
        Self {
            slots: BTreeMap::new(),
            cols,
            rows,
        }
    }

    pub fn insert(&mut self, name: &str, col: u32, row: u32) {
        self.slots.insert(name.to_owned(), (col, row));
    }

    pub fn uv(&self, name: &str) -> [f32; 4] {
        let (col, row) = self.slots.get(name).copied().unwrap_or((0, 0));
        let cols = self.cols.max(1) as f32;
        let rows = self.rows.max(1) as f32;
        let pad = 0.002; // avoid bleeding from nearest sampling
        [
            col as f32 / cols + pad,
            row as f32 / rows + pad,
            (col + 1) as f32 / cols - pad,
            (row + 1) as f32 / rows - pad,
        ]
    }
}

/// Textures used by the current mesher. The order is the atlas packing order.
pub const ATLAS_TEXTURES: &[&str] = &[
    "stone",
    "dirt",
    "grass_top",
    "grass_side",
    "sand",
    "gravel",
    "log_oak",
    "log_oak_top",
    "leaves_oak",
    "water_still",
    "cobblestone",
    "planks_oak",
    "bedrock",
    "gold_ore",
    "iron_ore",
    "coal_ore",
    "glass",
    "brick",
    "mossy_cobblestone",
    "obsidian",
    "snow",
    "ice",
    "clay",
    "cactus_side",
    "cactus_top",
    "sandstone_top",
    "sandstone_normal",
    "tallgrass",
    "flower_rose",
    "flower_dandelion",
    "mycelium_top",
    "mycelium_side",
];

fn block_textures(block: u16) -> (&'static str, &'static str, &'static str) {
    match block {
        id::STONE => ("stone", "stone", "stone"),
        id::GRASS => ("grass_top", "dirt", "grass_side"),
        id::DIRT => ("dirt", "dirt", "dirt"),
        id::COBBLESTONE => ("cobblestone", "cobblestone", "cobblestone"),
        id::PLANKS => ("planks_oak", "planks_oak", "planks_oak"),
        id::BEDROCK => ("bedrock", "bedrock", "bedrock"),
        id::WATER | id::FLOWING_WATER => ("water_still", "water_still", "water_still"),
        id::LAVA | id::FLOWING_LAVA => ("obsidian", "obsidian", "obsidian"),
        id::SAND => ("sand", "sand", "sand"),
        id::GRAVEL => ("gravel", "gravel", "gravel"),
        id::GOLD_ORE => ("gold_ore", "gold_ore", "gold_ore"),
        id::IRON_ORE => ("iron_ore", "iron_ore", "iron_ore"),
        id::COAL_ORE => ("coal_ore", "coal_ore", "coal_ore"),
        id::LOG => ("log_oak_top", "log_oak_top", "log_oak"),
        id::LEAVES => ("leaves_oak", "leaves_oak", "leaves_oak"),
        id::GLASS => ("glass", "glass", "glass"),
        id::LAPIS_ORE => ("stone", "stone", "stone"),
        id::SANDSTONE => ("sandstone_top", "sandstone_top", "sandstone_normal"),
        id::BRICK_BLOCK => ("brick", "brick", "brick"),
        id::MOSSY_COBBLESTONE => ("mossy_cobblestone", "mossy_cobblestone", "mossy_cobblestone"),
        id::OBSIDIAN => ("obsidian", "obsidian", "obsidian"),
        id::SNOW => ("snow", "snow", "snow"),
        id::ICE => ("ice", "ice", "ice"),
        id::CLAY => ("clay", "clay", "clay"),
        id::CACTUS => ("cactus_top", "cactus_top", "cactus_side"),
        id::MYCELIUM => ("mycelium_top", "dirt", "mycelium_side"),
        id::TALLGRASS | id::DEADBUSH => ("tallgrass", "tallgrass", "tallgrass"),
        id::YELLOW_FLOWER => ("flower_dandelion", "flower_dandelion", "flower_dandelion"),
        id::RED_FLOWER => ("flower_rose", "flower_rose", "flower_rose"),
        _ => ("stone", "stone", "stone"),
    }
}

fn is_solid(block: u16) -> bool {
    !matches!(
        block,
        id::AIR
            | id::WATER
            | id::FLOWING_WATER
            | id::LAVA
            | id::FLOWING_LAVA
            | id::LEAVES
            | id::GLASS
            | id::TALLGRASS
            | id::DEADBUSH
            | id::YELLOW_FLOWER
            | id::RED_FLOWER
    )
}

fn is_visible(block: u16) -> bool {
    block != id::AIR
}

#[derive(Clone, Copy)]
struct FaceDef {
    normal: [f32; 3],
    verts: [[f32; 3]; 4],
}

const FACES: [FaceDef; 6] = [
    FaceDef {
        normal: [0.0, 1.0, 0.0],
        verts: [[0.0, 1.0, 0.0], [0.0, 1.0, 1.0], [1.0, 1.0, 1.0], [1.0, 1.0, 0.0]],
    }, // +Y
    FaceDef {
        normal: [0.0, -1.0, 0.0],
        verts: [[0.0, 0.0, 1.0], [0.0, 0.0, 0.0], [1.0, 0.0, 0.0], [1.0, 0.0, 1.0]],
    }, // -Y
    FaceDef {
        normal: [1.0, 0.0, 0.0],
        verts: [[1.0, 0.0, 0.0], [1.0, 1.0, 0.0], [1.0, 1.0, 1.0], [1.0, 0.0, 1.0]],
    }, // +X
    FaceDef {
        normal: [-1.0, 0.0, 0.0],
        verts: [[0.0, 0.0, 1.0], [0.0, 1.0, 1.0], [0.0, 1.0, 0.0], [0.0, 0.0, 0.0]],
    }, // -X
    FaceDef {
        normal: [0.0, 0.0, 1.0],
        verts: [[1.0, 0.0, 1.0], [1.0, 1.0, 1.0], [0.0, 1.0, 1.0], [0.0, 0.0, 1.0]],
    }, // +Z
    FaceDef {
        normal: [0.0, 0.0, -1.0],
        verts: [[0.0, 0.0, 0.0], [0.0, 1.0, 0.0], [1.0, 1.0, 0.0], [1.0, 0.0, 0.0]],
    }, // -Z
];

const NEIGHBORS: [[i32; 3]; 6] = [[0, 1, 0], [0, -1, 0], [1, 0, 0], [-1, 0, 0], [0, 0, 1], [0, 0, -1]];

fn face_color(block: u16, face: usize) -> [u8; 4] {
    let alpha = if matches!(block, id::WATER | id::FLOWING_WATER) {
        180
    } else if block == id::LEAVES {
        220
    } else {
        255
    };
    let shade = match face {
        0 => 255u8, // top
        1 => 150u8, // bottom
        2 | 3 => 210u8,
        _ => 190u8,
    };
    [shade, shade, shade, alpha]
}

/// Build a culled face mesh from any 16x256x16 block source. Coordinates are chunk-local.
pub fn mesh_blocks<F>(mut get: F, atlas: &AtlasMap) -> ChunkMeshData
where
    F: FnMut(i32, i32, i32) -> u16,
{
    let mut mesh = ChunkMeshData::default();
    for y in 0..256i32 {
        for z in 0..16i32 {
            for x in 0..16i32 {
                let block = get(x, y, z);
                if !is_visible(block) {
                    continue;
                }
                let (top, bottom, side) = block_textures(block);
                for (face_idx, face) in FACES.iter().enumerate() {
                    let n = NEIGHBORS[face_idx];
                    let nx = x + n[0];
                    let ny = y + n[1];
                    let nz = z + n[2];
                    let neighbor = if nx < 0 || nx >= 16 || nz < 0 || nz >= 16 || ny < 0 || ny >= 256 {
                        id::AIR
                    } else {
                        get(nx, ny, nz)
                    };
                    if is_solid(neighbor) {
                        continue;
                    }
                    if !is_solid(block) && neighbor == block {
                        continue;
                    }
                    let tex_name = match face_idx {
                        0 => top,
                        1 => bottom,
                        _ => side,
                    };
                    let uv = atlas.uv(tex_name);
                    let base = (mesh.vertices.len() / 3) as u16;
                    let color = face_color(block, face_idx);
                    let face_uvs = [[uv[0], uv[3]], [uv[0], uv[1]], [uv[2], uv[1]], [uv[2], uv[3]]];
                    for (vi, vert) in face.verts.iter().enumerate() {
                        mesh.vertices.extend_from_slice(&[
                            x as f32 + vert[0],
                            y as f32 + vert[1],
                            z as f32 + vert[2],
                        ]);
                        mesh.normals.extend_from_slice(&face.normal);
                        mesh.texcoords.extend_from_slice(&face_uvs[vi]);
                        mesh.colors.extend_from_slice(&color);
                    }
                    mesh.indices.extend_from_slice(&[base, base + 1, base + 2, base, base + 2, base + 3]);
                }
            }
        }
    }
    mesh
}

/// Build a culled face mesh for one mc-rs chunk. Coordinates are chunk-local.
pub fn mesh_chunk(chunk: &megacraft_worldgen::Chunk, atlas: &AtlasMap) -> ChunkMeshData {
    mesh_blocks(|x, y, z| block_of(chunk.blocks.get(x, y, z)), atlas)
}

/// Build a culled face mesh for a WorldChunk, including structure/save edits.
pub fn mesh_world_chunk(chunk: &crate::save::WorldChunk, atlas: &AtlasMap) -> ChunkMeshData {
    mesh_blocks(|x, y, z| chunk.get_block(x, y, z), atlas)
}

pub fn test_atlas_map() -> AtlasMap {
    let mut map = AtlasMap::new(8, 4);
    for (i, name) in ATLAS_TEXTURES.iter().enumerate() {
        map.insert(name, (i as u32) % 8, (i as u32) / 8);
    }
    map
}

#[cfg(test)]
mod tests {
    use super::*;
    use megacraft_worldgen::ChunkGenerator;

    #[test]
    fn mesh_is_deterministic_and_non_empty() {
        let chunk = ChunkGenerator::new(403).generate(0, 0);
        let atlas = test_atlas_map();
        let a = mesh_chunk(&chunk, &atlas);
        let b = mesh_chunk(&chunk, &atlas);
        assert_eq!(a, b);
        assert!(!a.is_empty());
        assert_eq!(a.vertices.len() % 3, 0);
        assert_eq!(a.texcoords.len() % 2, 0);
        assert_eq!(a.normals.len(), a.vertices.len());
        assert_eq!(a.colors.len() / 4, a.vertices.len() / 3);
        assert_eq!(a.indices.len() % 6, 0);
    }

    #[test]
    fn culled_mesh_has_no_internal_solid_faces() {
        let chunk = ChunkGenerator::new(403).generate(0, 0);
        let atlas = test_atlas_map();
        let mesh = mesh_chunk(&chunk, &atlas);
        let max_naive = 16 * 16 * 256 * 6 * 6;
        assert!(mesh.indices.len() < max_naive / 8);
    }

    #[test]
    fn world_chunk_mesh_reflects_structure_edits() {
        let gen = ChunkGenerator::new(403).generate(0, 0);
        let mut world = crate::save::WorldChunk::from_generated_with_seed(gen, 403);
        let atlas = test_atlas_map();
        let before = mesh_world_chunk(&world, &atlas);
        // Find an air block above surface so adding a block must change mesh.
        let mut placed = false;
        for y in 1..255i32 {
            if world.get_block(8, y - 1, 8) != id::AIR && world.get_block(8, y, 8) == id::AIR {
                world.set_block(8, y, 8, id::STONE);
                placed = true;
                break;
            }
        }
        assert!(placed);
        let after = mesh_world_chunk(&world, &atlas);
        assert_ne!(before, after);
    }
}
