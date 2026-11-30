//! Host-testable first-person player state.
//!
//! The Android renderer owns one `Player`; movement, gravity, ground snapping
//! and look angles are plain maths so they can be verified without a GPU or a
//! JNI environment. Terrain collision is deliberately simple: a column height
//! callback supplies the top of the highest non-air block, and the player is
//! snapped to `ground + EYE_HEIGHT` after each step.

const EYE_HEIGHT: f32 = 1.62;
const GRAVITY: f32 = 24.0;
const JUMP_SPEED: f32 = 8.4;
const WALK_SPEED: f32 = 4.3;
const SPRINT_SPEED: f32 = 7.0;
const LOOK_SPEED: f32 = 1.8;
const MAX_PITCH: f32 = 1.48;
const MAX_STEP: f32 = 1.2;

#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct Controls {
    pub forward: bool,
    pub back: bool,
    pub left: bool,
    pub right: bool,
    pub jump: bool,
    pub sprint: bool,
    pub look_left: bool,
    pub look_right: bool,
    pub look_up: bool,
    pub look_down: bool,
}

#[derive(Clone, Debug, PartialEq)]
pub struct Player {
    /// Eye position in world coordinates.
    pub x: f32,
    pub y: f32,
    pub z: f32,
    /// Horizontal heading in radians; 0 looks toward -Z.
    pub yaw: f32,
    /// Vertical look in radians; positive looks upward.
    pub pitch: f32,
    pub vertical_velocity: f32,
    pub on_ground: bool,
}

impl Player {
    /// Spawn at `x,z` on top of the column returned by `ground_at`.
    pub fn spawn<F>(x: f32, z: f32, ground_at: F) -> Self
    where
        F: FnOnce(f32, f32) -> f32,
    {
        Self {
            x,
            y: ground_at(x, z) + EYE_HEIGHT,
            z,
            yaw: 0.0,
            pitch: -0.12,
            vertical_velocity: 0.0,
            on_ground: true,
        }
    }

    /// Unit forward vector from the current yaw/pitch.
    pub fn forward(&self) -> [f32; 3] {
        let cp = self.pitch.cos();
        [self.yaw.sin() * cp, self.pitch.sin(), -self.yaw.cos() * cp]
    }

    /// Unit right vector in the horizontal plane.
    pub fn right(&self) -> [f32; 3] {
        [self.yaw.cos(), 0.0, self.yaw.sin()]
    }
}

/// Advance one frame. `ground_at` receives world-space x/z and returns the
/// top Y coordinate of the solid column at that position.
pub fn update<F>(player: &mut Player, controls: Controls, dt: f32, ground_at: F)
where
    F: Fn(f32, f32) -> f32,
{
    let dt = dt.clamp(0.0, 0.1);
    if dt == 0.0 {
        return;
    }

    if controls.look_left {
        player.yaw -= LOOK_SPEED * dt;
    }
    if controls.look_right {
        player.yaw += LOOK_SPEED * dt;
    }
    if controls.look_up {
        player.pitch += LOOK_SPEED * dt;
    }
    if controls.look_down {
        player.pitch -= LOOK_SPEED * dt;
    }
    player.pitch = player.pitch.clamp(-MAX_PITCH, MAX_PITCH);

    let mut dx = 0.0f32;
    let mut dz = 0.0f32;
    if controls.forward {
        dx += player.yaw.sin();
        dz -= player.yaw.cos();
    }
    if controls.back {
        dx -= player.yaw.sin();
        dz += player.yaw.cos();
    }
    if controls.right {
        dx += player.yaw.cos();
        dz += player.yaw.sin();
    }
    if controls.left {
        dx -= player.yaw.cos();
        dz -= player.yaw.sin();
    }
    let len = (dx * dx + dz * dz).sqrt();
    if len > 0.0001 {
        let speed = if controls.sprint { SPRINT_SPEED } else { WALK_SPEED };
        dx = dx / len * speed * dt;
        dz = dz / len * speed * dt;
        let current_ground = ground_at(player.x, player.z);
        if ground_at(player.x + dx, player.z) <= current_ground + MAX_STEP {
            player.x += dx;
        }
        if ground_at(player.x, player.z + dz) <= current_ground + MAX_STEP {
            player.z += dz;
        }
    }

    if controls.jump && player.on_ground {
        player.vertical_velocity = JUMP_SPEED;
        player.on_ground = false;
    }
    player.vertical_velocity -= GRAVITY * dt;
    player.y += player.vertical_velocity * dt;

    let ground_eye = ground_at(player.x, player.z) + EYE_HEIGHT;
    if player.y <= ground_eye {
        player.y = ground_eye;
        player.vertical_velocity = 0.0;
        player.on_ground = true;
    } else {
        player.on_ground = false;
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn spawn_sits_on_the_column() {
        let player = Player::spawn(8.5, 8.5, |_, _| 64.0);
        assert_eq!(player.x, 8.5);
        assert_eq!(player.z, 8.5);
        assert_eq!(player.y, 64.0 + EYE_HEIGHT);
        assert!(player.on_ground);
    }

    #[test]
    fn walking_forward_moves_toward_negative_z_at_zero_yaw() {
        let mut player = Player::spawn(8.0, 8.0, |_, _| 0.0);
        let controls = Controls { forward: true, ..Controls::default() };
        update(&mut player, controls, 0.1, |_, _| 0.0);
        assert!(player.z < 8.0);
        assert!((player.x - 8.0).abs() < 0.0001);
    }

    #[test]
    fn jump_rises_then_lands_on_the_same_column() {
        let mut player = Player::spawn(8.0, 8.0, |_, _| 12.0);
        update(&mut player, Controls { jump: true, ..Controls::default() }, 0.05, |_, _| 12.0);
        assert!(player.y > 12.0 + EYE_HEIGHT);
        assert!(!player.on_ground);
        for _ in 0..40 {
            update(&mut player, Controls::default(), 0.05, |_, _| 12.0);
        }
        assert_eq!(player.y, 12.0 + EYE_HEIGHT);
        assert!(player.on_ground);
    }

    #[test]
    fn steep_columns_block_horizontal_movement() {
        let mut player = Player::spawn(8.0, 8.0, |x, _| if x > 8.5 { 10.0 } else { 0.0 });
        let controls = Controls { right: true, sprint: true, ..Controls::default() };
        update(&mut player, controls, 0.1, |x, _| if x > 8.5 { 10.0 } else { 0.0 });
        assert_eq!(player.x, 8.0);
    }

    #[test]
    fn look_angles_are_clamped() {
        let mut player = Player::spawn(8.0, 8.0, |_, _| 0.0);
        let controls = Controls { look_up: true, ..Controls::default() };
        for _ in 0..100 {
            update(&mut player, controls, 0.1, |_, _| 0.0);
        }
        assert_eq!(player.pitch, MAX_PITCH);
    }
}
