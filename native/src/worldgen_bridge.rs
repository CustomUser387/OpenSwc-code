//! Bridge to the pinned mc-rs 1.12.2 overworld generator.
//!
//! The vendored crate is a bit-exact clean-room port. It is wired into the
//! library here so that it compiles for both Android ABIs; no extra JNI export
//! is added, preserving the original ten-symbol export surface. The renderer
//! and save layer that will consume `chunk_states` are still unported.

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
}
