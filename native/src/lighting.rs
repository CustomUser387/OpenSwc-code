//! Clean-room terrain lighting/fog parameters used by the Android shader.
//!
//! The original shipped GLSL is kept byte-identical under `original/assets`
//! for parity comparisons. This module supplies the small host-testable subset
//! wired into the rebuilt custom terrain shader: daylight tint, simple voxel
//! light mixing and a distance fog blend with configurable sky colours.

#[derive(Clone, Copy, Debug, PartialEq)]
pub struct Environment {
    /// 0 = full daylight, 1 = full night.
    pub world_darkness: f32,
    pub rain_amount: f32,
    pub sunset: f32,
    pub fog_start: f32,
    pub fog_end: f32,
    pub sky_top: [f32; 3],
    pub sky_bottom: [f32; 3],
}

impl Default for Environment {
    fn default() -> Self {
        Self {
            world_darkness: 0.0,
            rain_amount: 0.0,
            sunset: 0.0,
            fog_start: 48.0,
            fog_end: 176.0,
            sky_top: [0.36, 0.55, 0.84],
            sky_bottom: [0.72, 0.82, 0.93],
        }
    }
}

impl Environment {
    /// Scalar multiplier matching the original non-fancy night tint path.
    pub fn daylight(&self) -> [f32; 3] {
        mix3([1.0, 1.0, 1.0], [0.22, 0.26, 0.38], self.world_darkness)
    }

    /// Blend factor for distance fog; clamped to [0, 1].
    pub fn fog_factor(&self, distance: f32) -> f32 {
        let span = (self.fog_end - self.fog_start).max(0.001);
        ((distance - self.fog_start) / span).clamp(0.0, 1.0)
    }

    /// Sky colour at a view ray height in [-1, 1], including the sunset tint
    /// used by the original terrain fragment shader.
    pub fn fog_color(&self, ray_y: f32) -> [f32; 3] {
        let t = smoothstep(0.0, 0.55, ray_y);
        let base = mix3(self.sky_bottom, self.sky_top, t);
        if self.sunset <= 0.0 {
            return base;
        }
        let horizon = 1.0 - smoothstep(0.0, 0.5, ray_y.abs());
        mix3(base, [1.0, 0.32, 0.10], (self.sunset * horizon * 0.55).clamp(0.0, 1.0))
    }

    /// Tint from stored sky/block light levels, matching `VoxelIllumination`'s
    /// non-fancy branch closely enough for predictable terrain brightness.
    pub fn voxel_tint(&self, sky: f32, block: f32) -> [f32; 3] {
        let sky_curve = sky * (0.70 - 0.28 * self.world_darkness)
            + 0.18 * sky.powi(8) * (1.0 - self.world_darkness);
        let level = sky_curve.max(block);
        let value = 0.08 + 0.92 * level;
        mix3([value, value, value], [0.70, 0.82, 1.0], self.world_darkness * 0.12)
    }
}

fn mix3(a: [f32; 3], b: [f32; 3], t: f32) -> [f32; 3] {
    let t = t.clamp(0.0, 1.0);
    [
        a[0] + (b[0] - a[0]) * t,
        a[1] + (b[1] - a[1]) * t,
        a[2] + (b[2] - a[2]) * t,
    ]
}

fn smoothstep(edge0: f32, edge1: f32, x: f32) -> f32 {
    let t = ((x - edge0) / (edge1 - edge0)).clamp(0.0, 1.0);
    t * t * (3.0 - 2.0 * t)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn default_daylight_is_white() {
        assert_eq!(Environment::default().daylight(), [1.0, 1.0, 1.0]);
    }

    #[test]
    fn fog_factor_is_clamped_around_the_range() {
        let env = Environment::default();
        assert_eq!(env.fog_factor(0.0), 0.0);
        assert_eq!(env.fog_factor(env.fog_start), 0.0);
        assert_eq!(env.fog_factor(env.fog_end), 1.0);
        assert_eq!(env.fog_factor(1000.0), 1.0);
    }

    #[test]
    fn fog_color_uses_sky_gradient() {
        let env = Environment::default();
        let low = env.fog_color(-1.0);
        let high = env.fog_color(1.0);
        assert!(high[0] < low[0]);
        assert!(high[2] > high[0]);
    }

    #[test]
    fn sunset_adds_warm_horizon_color() {
        let env = Environment { sunset: 1.0, ..Environment::default() };
        let horizon = env.fog_color(0.0);
        assert!(horizon[0] > horizon[2]);
    }

    #[test]
    fn block_light_never_goes_below_the_eight_percent_floor() {
        let env = Environment::default();
        let tint = env.voxel_tint(0.0, 0.0);
        assert!(tint[0] >= 0.08);
    }
}
