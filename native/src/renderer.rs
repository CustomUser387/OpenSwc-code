//! raylib-backed renderer, compiled only for Android.
//!
//! raylib 5.5 is vendored with hidden visibility and statically linked, matching
//! the engine backend identified from the original binary (`rlgl`, `rmodels`,
//! `raudio`). The loop now draws a real generated chunk surface, a localized
//! menu stack and the Lua-driven chat/toast HUD.

use std::ffi::{c_char, c_int, CString};

use crate::worldgen_bridge::{SurfaceCube, WorldGen};

#[repr(C)]
#[derive(Clone, Copy)]
struct Vector3 {
    x: f32,
    y: f32,
    z: f32,
}

#[repr(C)]
#[derive(Clone, Copy)]
struct Camera3D {
    camera_type: c_int,
    position: Vector3,
    target: Vector3,
    up: Vector3,
    fov: f32,
    projection: c_int,
    near_plane: f32,
    far_plane: f32,
}

#[repr(C)]
#[derive(Clone, Copy)]
struct Color {
    r: u8,
    g: u8,
    b: u8,
    a: u8,
}

#[link(name = "raylib", kind = "static")]
extern "C" {
    fn InitWindow(width: c_int, height: c_int, title: *const c_char);
    fn CloseWindow();
    fn WindowShouldClose() -> c_int;
    fn BeginDrawing();
    fn EndDrawing();
    fn ClearBackground(color: Color);
    fn DrawRectangle(pos_x: c_int, pos_y: c_int, width: c_int, height: c_int, color: Color);
    fn DrawText(text: *const c_char, pos_x: c_int, pos_y: c_int, font_size: c_int, color: Color);
    fn GetScreenWidth() -> c_int;
    fn GetScreenHeight() -> c_int;
    fn GetFrameTime() -> f32;
    fn SetTargetFPS(fps: c_int);
    fn IsKeyPressed(key: c_int) -> c_int;
    fn BeginMode3D(camera: Camera3D);
    fn EndMode3D();
    fn DrawCube(position: Vector3, width: f32, height: f32, depth: f32, color: Color);
}

const KEY_UP: c_int = 265;
const KEY_DOWN: c_int = 264;
const KEY_ENTER: c_int = 257;
const KEY_ESCAPE: c_int = 256;

/// Draw one HUD line, truncating to the visible width so long chat/toast text
/// cannot spill outside the window.
unsafe fn draw_line(text: &str, x: c_int, y: c_int, width: c_int) {
    let capacity = ((width - x - 4).max(0) as usize) / 8;
    let line: String = text.replace('\0', "").chars().take(capacity).collect();
    if let Ok(line) = CString::new(line) {
        DrawText(line.as_ptr(), x, y, 16, Color { r: 255, g: 255, b: 255, a: 255 });
    }
}

/// Draw centred text without relying on a font metrics FFI call. The estimate
/// is close enough for the menu labels used by this port.
unsafe fn draw_centered(text: &str, y: c_int, width: c_int, size: c_int) {
    let estimate = (text.chars().count() * (size as usize / 2)).min(usize::MAX) as c_int;
    let x = (width - estimate).max(4) / 2;
    if let Ok(text) = CString::new(text.replace('\0', "")) {
        DrawText(text.as_ptr(), x, y, size, Color { r: 255, g: 255, b: 255, a: 255 });
    }
}

fn block_color(block: u16) -> Color {
    match block {
        1 => Color { r: 128, g: 128, b: 128, a: 255 }, // stone
        2 | 18 => Color { r: 86, g: 150, b: 72, a: 255 }, // grass / leaves
        3 => Color { r: 134, g: 96, b: 64, a: 255 },  // dirt
        8 | 9 => Color { r: 58, g: 110, b: 190, a: 200 }, // water
        12 | 24 => Color { r: 219, g: 207, b: 163, a: 255 }, // sand
        17 => Color { r: 102, g: 72, b: 44, a: 255 }, // log
        14 | 15 | 16 | 21 | 56 | 73 | 129 => Color { r: 145, g: 145, b: 155, a: 255 }, // ore
        _ => Color { r: 112, g: 112, b: 112, a: 255 },
    }
}

struct TerrainView {
    seed: i64,
    cubes: Vec<SurfaceCube>,
}

impl TerrainView {
    fn new(seed: i64) -> Self {
        let generator = WorldGen::new(seed);
        let mut cubes = Vec::with_capacity(256);
        for x in 0..1 {
            for z in 0..1 {
                cubes.extend(generator.surface_cubes(x, z));
            }
        }
        Self { seed, cubes }
    }
}

unsafe fn draw_terrain(terrain: &TerrainView) {
    if terrain.cubes.is_empty() {
        return;
    }
    let mean_y = terrain.cubes.iter().map(|cube| cube.y).sum::<f32>() / terrain.cubes.len() as f32;
    let camera = Camera3D {
        camera_type: 0, // CAMERA_PERSPECTIVE
        position: Vector3 { x: 8.0, y: mean_y + 18.0, z: 26.0 },
        target: Vector3 { x: 8.0, y: mean_y, z: 8.0 },
        up: Vector3 { x: 0.0, y: 1.0, z: 0.0 },
        fov: 60.0,
        projection: 0,
        near_plane: 0.1,
        far_plane: 256.0,
    };
    BeginMode3D(camera);
    for cube in &terrain.cubes {
        DrawCube(
            Vector3 { x: cube.x, y: cube.y, z: cube.z },
            1.0,
            1.0,
            1.0,
            block_color(cube.block),
        );
    }
    EndMode3D();
}

unsafe fn draw_menu(width: c_int, height: c_int) {
    let items = crate::ui::menu_items();
    let selected = crate::ui::selected();
    let panel_height = 64 + items.len() as c_int * 44;
    let panel_x = (width - 360).max(4) / 2;
    let panel_y = (height - panel_height).max(48) / 2;
    DrawRectangle(panel_x, panel_y, 360, panel_height, Color { r: 12, g: 18, b: 26, a: 205 });
    draw_centered(&crate::ui::screen_title(), panel_y + 14, width, 24);
    for (index, item) in items.iter().enumerate() {
        let y = panel_y + 58 + index as c_int * 44;
        if index == selected {
            DrawRectangle(panel_x + 16, y - 6, 328, 38, Color { r: 64, g: 116, b: 180, a: 255 });
        }
        let estimate = (item.label.chars().count() * 8).min(usize::MAX) as c_int;
        let x = (width - estimate).max(4) / 2;
        if let Ok(label) = CString::new(item.label.replace('\0', "")) {
            DrawText(label.as_ptr(), x, y, 18, Color { r: 255, g: 255, b: 255, a: 255 });
        }
    }
}

unsafe fn poll_keyboard() {
    if IsKeyPressed(KEY_UP) != 0 {
        crate::ui::move_selection(-1);
    }
    if IsKeyPressed(KEY_DOWN) != 0 {
        crate::ui::move_selection(1);
    }
    if IsKeyPressed(KEY_ENTER) != 0 {
        crate::ui::activate();
    }
    if IsKeyPressed(KEY_ESCAPE) != 0 {
        crate::ui::back();
    }
}

/// Publish a completed socket probe to Lua on the render thread. The worker
/// never touches the VM, so listeners stay on the single Lua-owning thread.
fn pump_network() {
    let Some(info) = crate::network::session_pump() else { return };
    let online = info.phase == crate::network::SessionPhase::Online;
    let detail = if online {
        format!("{} ({} ms)", info.server_id, info.latency_ms)
    } else {
        info.error.clone()
    };
    crate::events::emit(
        "network_status",
        &[
            ("host", crate::events::Field::from(info.host.as_str())),
            ("port", crate::events::Field::Number(info.port as f64)),
            ("online", crate::events::Field::Bool(online)),
            ("server_id", crate::events::Field::from(info.server_id.as_str())),
            ("latency", crate::events::Field::Number(info.latency_ms as f64)),
            ("detail", crate::events::Field::from(detail.as_str())),
        ],
    );
    if !detail.is_empty() {
        crate::chat::print(&detail);
    }
}

/// Application entry point called by raylib's `android_main`.
pub fn run() -> c_int {
    unsafe {
        let title = CString::new("MegaCraft 0.4.2").expect("title");
        InitWindow(0, 0, title.as_ptr());
        SetTargetFPS(60);
        crate::audio::init_for_android();

        // Keep the VM alive for the whole session: the event bus lives in its
        // Lua registry, so dropping it here would silently disable every mod.
        let lua_vm = match crate::lua_vm::LuaVm::new() {
            Ok(vm) => vm,
            Err(message) => {
                crate::chat::print(&format!("Lua VM: {message}"));
                CloseWindow();
                return 1;
            }
        };
        crate::settings::configure_default();
        let _ = crate::settings::load();
        crate::ui::reset();
        crate::ui::apply_saved_locale();
        let api_version = lua_vm.load_api().unwrap_or_else(|error| {
            crate::chat::print(&format!("Lua API: {error}"));
            "unavailable".to_owned()
        });

        let mut frame: u64 = 0;
        let mut terrain = TerrainView::new(crate::worldgen_bridge::current_seed());
        while WindowShouldClose() == 0 {
            // `Scheduler` in api_base.lua advances from this event; without it
            // every recovered `schedule*Task` callback stays idle.
            let dt = GetFrameTime().max(0.0) as f64;
            crate::events::emit(
                "tick",
                &[
                    ("dt", crate::events::Field::Number(dt)),
                    ("frame", crate::events::Field::Number(frame as f64)),
                ],
            );
            crate::ui::poll_input();
            poll_keyboard();
            pump_network();

            let seed = crate::worldgen_bridge::current_seed();
            if terrain.seed != seed {
                terrain = TerrainView::new(seed);
            }

            let width = GetScreenWidth();
            let height = GetScreenHeight();
            BeginDrawing();
            ClearBackground(Color { r: 120, g: 170, b: 220, a: 255 });
            draw_terrain(&terrain);
            let status = crate::localization::format_key(
                "ui.status",
                &[&api_version, &frame.to_string()],
            );
            draw_line(&status, 12, 12, width);
            if let Some(info) = crate::network::session_info() {
                let phase = match info.phase {
                    crate::network::SessionPhase::Idle => "idle",
                    crate::network::SessionPhase::Connecting => "connecting",
                    crate::network::SessionPhase::Online => "online",
                    crate::network::SessionPhase::Failed => "failed",
                };
                draw_line(
                    &format!("{}:{} {}", info.host, info.port, phase),
                    12,
                    30,
                    width,
                );
            }
            if crate::ui::current_screen() != crate::ui::Screen::MainMenu {
                draw_menu(width, height);
            } else if let Some(line) = crate::chat::lines().last() {
                draw_line(line, 12, 52, width);
            }
            if let Some(toast) = crate::ui::recent().last() {
                draw_line(toast, 12, height.saturating_sub(28), width);
            }
            EndDrawing();
            frame += 1;
        }
        crate::events::emit("lifecycle_disable", &[]);
        let _ = crate::settings::flush();
        drop(lua_vm);
        crate::audio::close_for_android();
        CloseWindow();
    }
    0
}
