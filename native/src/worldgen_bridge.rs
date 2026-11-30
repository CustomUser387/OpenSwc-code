//! Bridge to the pinned mc-rs 1.12.2 overworld generator.
//!
//! The vendored crate is a bit-exact clean-room port. It is wired into the
//! library here so that it compiles for both Android ABIs; no extra JNI export
//! is added, preserving the original ten-symbol export surface. The renderer
//! and save layer that will consume `chunk_states` are still unported.

use megacraft_worldgen::blocks::block_of;
use megacraft_worldgen::{Chunk, ChunkGenerator};

/// Owning wrapper around the thread-safe, read-only generator.
pub struct WorldGen {
    generator: ChunkGenerator,
}

impl WorldGen {
    pub fn new(seed: i64) -> Self {
        Self {
            generator: ChunkGenerator::new(seed),
        }
    }

    pub fn seed(&self) -> i64 {
        self.generator.seed()
    }

    pub fn generate(&self, x: i32, z: i32) -> Chunk {
        self.generator.generate(x, z)
    }

    /// Block states in the primer's native index order (`x << 12 | z << 8 | y`),
    /// encoded little-endian u16. 65 536 states -> 131 072 bytes per chunk.
    pub fn chunk_states(&self, x: i32, z: i32) -> Vec<u8> {
        let chunk = self.generate(x, z);
        let mut out = Vec::with_capacity(chunk.blocks.data.len() * 2);
        for state in chunk.blocks.data.iter() {
            out.extend_from_slice(&state.to_le_bytes());
        }
        out
    }

    /// Top Y coordinate of the highest non-air block at world-space x/z.
    /// Used by the first-person renderer for deterministic ground collision.
    pub fn surface_height(&self, world_x: f32, world_z: f32) -> f32 {
        let bx = world_x.floor() as i32;
        let bz = world_z.floor() as i32;
        let chunk_x = bx.div_euclid(16);
        let chunk_z = bz.div_euclid(16);
        let local_x = bx.rem_euclid(16);
        let local_z = bz.rem_euclid(16);
        let chunk = self.generate(chunk_x, chunk_z);
        for y in (0..256).rev() {
            if block_of(chunk.blocks.get(local_x, y, local_z)) != megacraft_worldgen::blocks::id::AIR {
                return (y + 1) as f32;
            }
        }
        0.0
    }

    /// One drawable column per horizontal block position. The renderer uses
    /// this coarse surface view until a full greedy chunk mesher is ported; the
    /// block id is kept so colouring stays tied to real generated data.
    pub fn surface_cubes(&self, chunk_x: i32, chunk_z: i32) -> Vec<SurfaceCube> {
        let chunk = self.generate(chunk_x, chunk_z);
        let mut out = Vec::with_capacity(16 * 16);
        for x in 0..16 {
            for z in 0..16 {
                for y in (0..256).rev() {
                    let state = chunk.blocks.get(x, y, z);
                    let block = block_of(state);
                    if block != megacraft_worldgen::blocks::id::AIR {
                        out.push(SurfaceCube {
                            x: (chunk_x * 16 + x) as f32 + 0.5,
                            y: y as f32 + 0.5,
                            z: (chunk_z * 16 + z) as f32 + 0.5,
                            block,
                        });
                        break;
                    }
                }
            }
        }
        out
    }
}

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct SurfaceCube {
    /// World-space centre of the cube.
    pub x: f32,
    pub y: f32,
    pub z: f32,
    /// Numeric 1.12.2 block id, independent of metadata.
    pub block: u16,
}

/// Seed of the active world, falling back to the original build's default.
pub fn current_seed() -> i64 {
    crate::save::metadata()
        .lock()
        .ok()
        .and_then(|metadata| metadata.get("seed").and_then(crate::json::Json::as_f64))
        .unwrap_or(403.0) as i64
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn deterministic_for_a_seed() {
        let gen = WorldGen::new(403);
        let first = gen.chunk_states(0, 0);
        assert_eq!(first, gen.chunk_states(0, 0));
        assert_eq!(first.len(), 65536 * 2);
        assert_eq!(gen.seed(), 403);
    }

    #[test]
    fn different_coordinates_differ() {
        let gen = WorldGen::new(403);
        assert_ne!(gen.chunk_states(0, 0), gen.chunk_states(1, 0));
    }

    #[test]
    fn surface_height_matches_surface_cubes_across_chunk_borders() {
        let gen = WorldGen::new(403);
        for (world_x, world_z) in [(8.5f32, 8.5f32), (16.5, -0.5), (-1.5, 31.5)] {
            let chunk_x = (world_x.floor() as i32).div_euclid(16);
            let chunk_z = (world_z.floor() as i32).div_euclid(16);
            let cube = gen
                .surface_cubes(chunk_x, chunk_z)
                .into_iter()
                .find(|cube| cube.x.floor() == world_x.floor() && cube.z.floor() == world_z.floor())
                .expect("surface column");
            assert_eq!(gen.surface_height(world_x, world_z), cube.y + 0.5);
        }
    }

    #[test]
    fn surface_cubes_are_deterministic_and_world_spaced() {
        let gen = WorldGen::new(403);
        let first = gen.surface_cubes(1, -1);
        assert_eq!(first.len(), 256);
        assert_eq!(first, gen.surface_cubes(1, -1));
        assert!(first.iter().all(|cube| cube.x >= 16.5 && cube.x < 32.5));
        assert!(first.iter().all(|cube| cube.z >= -15.5 && cube.z < 0.5));
        assert!(first.iter().all(|cube| cube.block != 0));
        assert_eq!(current_seed(), 403);
    }
}
