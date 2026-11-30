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
    pub vertices: Vec<f32>,   // xyz
    pub texcoords: Vec<f32>,  // uv
    pub texcoords2: Vec<f32>, // tile repeat (u,v) for atlas tiling
    pub normals: Vec<f32>,    // xyz
    pub colors: Vec<u8>,      // rgba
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

/// Bake stored sky/block light into the vertex colour. The dynamic time and
/// weather uniforms are still applied by the fragment shader, so changing the
/// clock does not require re-uploading chunk meshes.
fn face_color(block: u16, face: usize, sky: u8, block_light: u8) -> [u8; 4] {
    let alpha = if matches!(block, id::WATER | id::FLOWING_WATER) {
        180
    } else if block == id::LEAVES {
        220
    } else {
        255
    };
    let shade = match face {
        0 => 1.0f32,
        1 => 0.59,
        2 | 3 => 0.82,
        _ => 0.75,
    };
    let tint = crate::lighting::Environment::default()
        .voxel_tint(sky as f32 / 15.0, block_light as f32 / 15.0);
    let channel = |index: usize| (tint[index] * shade * 255.0).round().clamp(0.0, 255.0) as u8;
    [channel(0), channel(1), channel(2), alpha]
}

#[derive(Clone, Copy, PartialEq, Eq)]
struct MaskCell {
    block: u16,
    tex: &'static str,
    sky: u8,
    block_light: u8,
}

fn push_quad(
    mesh: &mut ChunkMeshData,
    p0: [f32; 3], p1: [f32; 3], p2: [f32; 3], p3: [f32; 3],
    normal: [f32; 3], uv: [f32; 4], repeat: [f32; 2], color: [u8; 4],
) {
    let base = (mesh.vertices.len() / 3) as u16;
    let verts = [p0, p1, p2, p3];
    // texcoords: atlas rect corners. texcoords2: block repeat for tiling shader.
    // Shader computes: tileMin=floor(uv/tileSize)*tileSize; uv=tileMin+fract(uv2)*tileSize
    let uvs = [
        [uv[0], uv[3]],
        [uv[0], uv[1]],
        [uv[2], uv[1]],
        [uv[2], uv[3]],
    ];
    let uv2s = [[0.0, repeat[1]], [0.0, 0.0], [repeat[0], 0.0], [repeat[0], repeat[1]]];
    for i in 0..4 {
        mesh.vertices.extend_from_slice(&verts[i]);
        mesh.normals.extend_from_slice(&normal);
        mesh.texcoords.extend_from_slice(&uvs[i]);
        mesh.texcoords2.extend_from_slice(&uv2s[i]);
        mesh.colors.extend_from_slice(&color);
    }
    mesh.indices.extend_from_slice(&[base, base + 1, base + 2, base, base + 2, base + 3]);
}

/// Greedy face meshing over a 16x256x16 block source with stored light levels.
/// Coordinates are chunk-local; the light callback is sampled on the air side
/// of every emitted face, matching the voxel-light convention.
pub fn mesh_blocks_with_light<F, L>(mut get: F, mut light: L, atlas: &AtlasMap) -> ChunkMeshData
where
    F: FnMut(i32, i32, i32) -> u16,
    L: FnMut(i32, i32, i32) -> (u8, u8),
{
    let mut mesh = ChunkMeshData::default();
    // dims: [x,y,z]
    let dims = [16i32, 256i32, 16i32];

    for axis in 0..3usize { // 0=x,1=y,2=z
        let u_axis = (axis + 1) % 3;
        let v_axis = (axis + 2) % 3;
        let du = dims[u_axis];
        let dv = dims[v_axis];
        let d_axis = dims[axis];
        let mut mask = vec![None::<MaskCell>; (du * dv) as usize];

        let mut x = [0i32; 3];
        for d in -1..d_axis {
            // build mask
            for v in 0..dv {
                for u in 0..du {
                    x[axis] = d;
                    x[u_axis] = u;
                    x[v_axis] = v;
                    let a = if d >= 0 { get(x[0], x[1], x[2]) } else { id::AIR };
                    x[axis] = d + 1;
                    let b = if d + 1 < d_axis { get(x[0], x[1], x[2]) } else { id::AIR };
                    let idx = (u + v * du) as usize;
                    mask[idx] = None;
                    let a_vis = is_visible(a);
                    let b_vis = is_visible(b);
                    let a_solid = is_solid(a);
                    let b_solid = is_solid(b);
                    // emit face of a toward +axis if a visible and b doesn't occlude
                    let show_a = a_vis && !b_solid && !( !a_solid && b == a );
                    let show_b = b_vis && !a_solid && !( !b_solid && a == b );
                    if show_a && !show_b {
                        let (top, _bottom, side) = block_textures(a);
                        let tex = match axis { 1 => top, _ => side };
                        x[axis] = d + 1;
                        let (sky, block_light) = light(x[0], x[1], x[2]);
                        mask[idx] = Some(MaskCell { block: a, tex, sky, block_light });
                    } else if show_b && !show_a {
                        let (_top, bottom, side) = block_textures(b);
                        let tex = match axis { 1 => bottom, _ => side };
                        x[axis] = d;
                        let (sky, block_light) = light(x[0], x[1], x[2]);
                        mask[idx] = Some(MaskCell { block: b | 0x8000, tex, sky, block_light });
                    }
                }
            }

            // greedy merge mask
            let mut v = 0i32;
            while v < dv {
                let mut u = 0i32;
                while u < du {
                    let idx = (u + v * du) as usize;
                    let Some(cell) = mask[idx] else { u += 1; continue; };
                    let mut w = 1i32;
                    while u + w < du && mask[(u + w + v * du) as usize] == Some(cell) { w += 1; }
                    let mut h = 1i32;
                    'outer: while v + h < dv {
                        for k in 0..w {
                            if mask[(u + k + (v + h) * du) as usize] != Some(cell) { break 'outer; }
                        }
                        h += 1;
                    }
                    // clear
                    for y2 in 0..h { for x2 in 0..w { mask[(u + x2 + (v + y2) * du) as usize] = None; } }

                    let negative = (cell.block & 0x8000) != 0;
                    let block = cell.block & 0x7FFF;
                    let face_idx = match (axis, negative) { (0, false) => 2, (0, true) => 3, (1, false) => 0, (1, true) => 1, (2, false) => 4, (_, _) => 5 };
                    let normal = FACES[face_idx].normal;
                    let uv = atlas.uv(cell.tex);
                    let color = face_color(block, face_idx, cell.sky, cell.block_light);

                    // quad corners in chunk coords
                    let mut p = [0f32; 3];
                    p[axis] = (d + 1) as f32;
                    p[u_axis] = u as f32;
                    p[v_axis] = v as f32;
                    let mut duv = [0f32; 3]; duv[u_axis] = w as f32;
                    let mut dvv = [0f32; 3]; dvv[v_axis] = h as f32;

                    // Winding chosen so front face follows normal for culling.
                    let (p0,p1,p2,p3, repeat) = match (axis, negative) {
                        // +X: normal +X, quad in YZ plane, visible from +X
                        (0, false) => (
                            p,
                            [p[0]+dvv[0],p[1]+dvv[1],p[2]+dvv[2]],
                            [p[0]+duv[0]+dvv[0],p[1]+duv[1]+dvv[1],p[2]+duv[2]+dvv[2]],
                            [p[0]+duv[0],p[1]+duv[1],p[2]+duv[2]],
                            [h as f32, w as f32]
                        ),
                        // -X
                        (0, true) => (
                            p,
                            [p[0]+duv[0],p[1]+duv[1],p[2]+duv[2]],
                            [p[0]+duv[0]+dvv[0],p[1]+duv[1]+dvv[1],p[2]+duv[2]+dvv[2]],
                            [p[0]+dvv[0],p[1]+dvv[1],p[2]+dvv[2]],
                            [h as f32, w as f32]
                        ),
                        // +Y top, quad in XZ
                        (1, false) => (
                            [p[0]+dvv[0],p[1]+dvv[1],p[2]+dvv[2]],
                            p,
                            [p[0]+duv[0],p[1]+duv[1],p[2]+duv[2]],
                            [p[0]+duv[0]+dvv[0],p[1]+duv[1]+dvv[1],p[2]+duv[2]+dvv[2]],
                            [w as f32, h as f32]
                        ),
                        // -Y bottom
                        (1, true) => (
                            p,
                            [p[0]+dvv[0],p[1]+dvv[1],p[2]+dvv[2]],
                            [p[0]+duv[0]+dvv[0],p[1]+duv[1]+dvv[1],p[2]+duv[2]+dvv[2]],
                            [p[0]+duv[0],p[1]+duv[1],p[2]+duv[2]],
                            [w as f32, h as f32]
                        ),
                        // +Z
                        (2, false) => (
                            [p[0]+duv[0],p[1]+duv[1],p[2]+duv[2]],
                            [p[0]+duv[0]+dvv[0],p[1]+duv[1]+dvv[1],p[2]+duv[2]+dvv[2]],
                            [p[0]+dvv[0],p[1]+dvv[1],p[2]+dvv[2]],
                            p,
                            [w as f32, h as f32]
                        ),
                        // -Z
                        _ => (
                            p,
                            [p[0]+dvv[0],p[1]+dvv[1],p[2]+dvv[2]],
                            [p[0]+duv[0]+dvv[0],p[1]+duv[1]+dvv[1],p[2]+duv[2]+dvv[2]],
                            [p[0]+duv[0],p[1]+duv[1],p[2]+duv[2]],
                            [w as f32, h as f32]
                        ),
                    };
                    push_quad(&mut mesh, p0,p1,p2,p3, normal, uv, repeat, color);
                    u += w;
                }
                v += 1;
            }
        }
    }
    mesh
}

/// Greedy meshing without stored light, used by generated chunks and tests.
pub fn mesh_blocks<F>(get: F, atlas: &AtlasMap) -> ChunkMeshData
where
    F: FnMut(i32, i32, i32) -> u16,
{
    mesh_blocks_with_light(get, |_, _, _| (15, 0), atlas)
}

/// Build a culled face mesh for one mc-rs chunk. Coordinates are chunk-local.
pub fn mesh_chunk(chunk: &megacraft_worldgen::Chunk, atlas: &AtlasMap) -> ChunkMeshData {
    mesh_blocks(|x, y, z| block_of(chunk.blocks.get(x, y, z)), atlas)
}

/// Build a culled face mesh for a WorldChunk, including structure/save edits
/// and stored sky/block light.
pub fn mesh_world_chunk(chunk: &crate::save::WorldChunk, atlas: &AtlasMap) -> ChunkMeshData {
    mesh_blocks_with_light(
        |x, y, z| chunk.get_block(x, y, z),
        |x, y, z| chunk.light_at(x, y, z),
        atlas,
    )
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
    fn world_chunk_light_is_baked_into_mesh_colours() {
        let gen = ChunkGenerator::new(403).generate(0, 0);
        let mut world = crate::save::WorldChunk::from_generated_with_seed(gen, 403);
        world.sky_light.fill(0);
        world.block_light.fill(0);
        let atlas = test_atlas_map();
        let dark = mesh_world_chunk(&world, &atlas);
        world.sky_light.fill(15);
        world.block_light.fill(15);
        let bright = mesh_world_chunk(&world, &atlas);
        assert_eq!(dark.vertices, bright.vertices);
        assert_ne!(dark.colors, bright.colors);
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
