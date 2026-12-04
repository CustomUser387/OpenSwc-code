//! raylib-backed renderer, compiled only for Android.
//!
//! raylib 5.5 is vendored with hidden visibility and statically linked, matching
//! the engine backend identified from the original binary (`rlgl`, `rmodels`,
//! `raudio`). The loop draws a meshed generated chunk with textures, a localized
//! menu stack and the Lua-driven chat/toast HUD.

use std::ffi::{c_char, c_int, c_uint, c_void, CString};

use crate::terrain_render::{mesh_world_chunk, AtlasMap, ChunkMeshData, ATLAS_TEXTURES};
use crate::worldgen_bridge::WorldGen;

#[repr(C)]
#[derive(Clone, Copy, Default)]
struct Vector2 { x: f32, y: f32 }

#[repr(C)]
#[derive(Clone, Copy, Default)]
struct Vector3 { x: f32, y: f32, z: f32 }

#[repr(C)]
#[derive(Clone, Copy)]
struct Matrix {
    m0: f32, m4: f32, m8: f32, m12: f32,
    m1: f32, m5: f32, m9: f32, m13: f32,
    m2: f32, m6: f32, m10: f32, m14: f32,
    m3: f32, m7: f32, m11: f32, m15: f32,
}
impl Matrix {
    fn identity() -> Self {
        Self { m0:1.0,m4:0.0,m8:0.0,m12:0.0,m1:0.0,m5:1.0,m9:0.0,m13:0.0,m2:0.0,m6:0.0,m10:1.0,m14:0.0,m3:0.0,m7:0.0,m11:0.0,m15:1.0 }
    }
}

#[repr(C)]
#[derive(Clone, Copy)]
struct Camera3D { camera_type: c_int, position: Vector3, target: Vector3, up: Vector3, fov: f32, projection: c_int, near_plane: f32, far_plane: f32 }

#[repr(C)]
#[derive(Clone, Copy, PartialEq, Eq)]
struct Color { r: u8, g: u8, b: u8, a: u8 }

#[repr(C)]
#[derive(Clone, Copy)]
struct Rectangle { x: f32, y: f32, width: f32, height: f32 }

#[repr(C)]
#[derive(Clone, Copy)]
struct Image { data: *mut c_void, width: c_int, height: c_int, mipmaps: c_int, format: c_int }

#[repr(C)]
#[derive(Clone, Copy, Default)]
struct Texture { id: c_uint, width: c_int, height: c_int, mipmaps: c_int, format: c_int }

#[repr(C)]
#[derive(Clone, Copy)]
struct Shader { id: c_uint, locs: *mut c_int }

#[repr(C)]
#[derive(Clone, Copy)]
struct MaterialMap { texture: Texture, color: Color, value: f32 }

#[repr(C)]
#[derive(Clone, Copy)]
struct Material { shader: Shader, maps: *mut MaterialMap, params: [f32; 4] }

#[repr(C)]
#[derive(Clone, Copy)]
struct Mesh {
    vertex_count: c_int, triangle_count: c_int,
    vertices: *mut f32, texcoords: *mut f32, texcoords2: *mut f32, normals: *mut f32,
    tangents: *mut f32, colors: *mut u8, indices: *mut u16,
    anim_vertices: *mut f32, anim_normals: *mut f32, bone_ids: *mut u8, bone_weights: *mut f32,
    bone_matrices: *mut Matrix, bone_count: c_int, vao_id: c_uint, vbo_id: *mut c_uint,
}
impl Mesh {
    fn empty() -> Self {
        Self {
            vertex_count:0, triangle_count:0,
            vertices:std::ptr::null_mut(), texcoords:std::ptr::null_mut(), texcoords2:std::ptr::null_mut(),
            normals:std::ptr::null_mut(), tangents:std::ptr::null_mut(), colors:std::ptr::null_mut(),
            indices:std::ptr::null_mut(), anim_vertices:std::ptr::null_mut(), anim_normals:std::ptr::null_mut(),
            bone_ids:std::ptr::null_mut(), bone_weights:std::ptr::null_mut(), bone_matrices:std::ptr::null_mut(),
            bone_count:0, vao_id:0, vbo_id:std::ptr::null_mut(),
        }
    }
}

const PIXELFORMAT_UNCOMPRESSED_R8G8B8A8: c_int = 7;
const MATERIAL_MAP_DIFFUSE: c_int = 0;
const TEXTURE_FILTER_POINT: c_int = 0;

#[link(name = "raylib", kind = "static")]
extern "C" {
    fn InitWindow(width: c_int, height: c_int, title: *const c_char);
    fn CloseWindow();
    fn WindowShouldClose() -> c_int;
    fn SetTargetFPS(fps: c_int);
    fn GetScreenWidth() -> c_int;
    fn GetScreenHeight() -> c_int;
    fn BeginDrawing();
    fn EndDrawing();
    fn ClearBackground(color: Color);
    fn DrawText(text: *const c_char, x: c_int, y: c_int, font_size: c_int, color: Color);
    fn DrawRectangle(x: c_int, y: c_int, width: c_int, height: c_int, color: Color);
    fn BeginMode3D(camera: Camera3D);
    fn EndMode3D();
    fn DrawCube(position: Vector3, width: f32, height: f32, depth: f32, color: Color);
    fn GetFrameTime() -> f32;
    fn IsKeyPressed(key: c_int) -> c_int;
    fn IsKeyDown(key: c_int) -> c_int;
    fn IsMouseButtonPressed(button: c_int) -> c_int;
    fn GetMousePosition() -> Vector2;
    fn GetTouchPointCount() -> c_int;
    fn LoadFileData(file_name: *const c_char, data_size: *mut c_int) -> *mut u8;
    fn UnloadFileData(data: *mut u8);
    fn LoadImageFromMemory(file_type: *const c_char, file_data: *const u8, data_size: c_int) -> Image;
    fn GenImageColor(width: c_int, height: c_int, color: Color) -> Image;
    fn ImageDraw(dst: *mut Image, src: Image, src_rec: Rectangle, dst_rec: Rectangle, tint: Color);
    fn UnloadImage(image: Image);
    fn LoadTextureFromImage(image: Image) -> Texture;
    fn UnloadTexture(texture: Texture);
    fn SetTextureFilter(texture: Texture, filter: c_int);
    fn UploadMesh(mesh: *mut Mesh, dynamic: bool);
    fn UnloadMesh(mesh: Mesh);
    fn LoadMaterialDefault() -> Material;
    fn UnloadMaterial(material: Material);
    fn SetMaterialTexture(material: *mut Material, map_type: c_int, texture: Texture);
    fn DrawMesh(mesh: Mesh, material: Material, transform: Matrix);
    fn LoadShaderFromMemory(vs_code: *const c_char, fs_code: *const c_char) -> Shader;
    fn UnloadShader(shader: Shader);
    fn GetShaderLocation(shader: Shader, uniform_name: *const c_char) -> c_int;
    fn SetShaderValue(shader: Shader, loc_index: c_int, value: *const c_void, uniform_type: c_int);
}

const KEY_UP: c_int = 265;
const KEY_DOWN: c_int = 264;
const KEY_LEFT: c_int = 263;
const KEY_RIGHT: c_int = 262;
const KEY_ENTER: c_int = 257;
const KEY_ESCAPE: c_int = 256;
const KEY_W: c_int = 87;
const KEY_A: c_int = 65;
const KEY_S: c_int = 83;
const KEY_D: c_int = 68;
const KEY_SPACE: c_int = 32;
const KEY_LEFT_SHIFT: c_int = 340;
const MOUSE_BUTTON_LEFT: c_int = 0;

const SHADER_UNIFORM_FLOAT: c_int = 0;
const SHADER_UNIFORM_VEC2: c_int = 1;
const SHADER_UNIFORM_VEC3: c_int = 2;
const SHADER_UNIFORM_VEC4: c_int = 3;

const TERRAIN_VS: &str = r#"#version 100
attribute vec3 vertexPosition;
attribute vec2 vertexTexCoord;
attribute vec2 vertexTexCoord2;
attribute vec4 vertexColor;
attribute vec3 vertexNormal;
varying vec2 fragTexCoord;
varying vec2 fragTexCoord2;
varying vec4 fragColor;
varying vec3 fragNormal;
varying vec3 worldPos;
uniform mat4 mvp;
uniform mat4 matModel;
uniform vec3 cameraPos;
void main() {
    fragTexCoord = vertexTexCoord;
    fragTexCoord2 = vertexTexCoord2;
    fragColor = vertexColor;
    fragNormal = normalize(vec3(matModel * vec4(vertexNormal, 0.0)));
    worldPos = (matModel * vec4(vertexPosition, 1.0)).xyz - cameraPos;
    gl_Position = mvp * vec4(vertexPosition, 1.0);
}
"#;

const TERRAIN_FS: &str = r#"#version 100
precision mediump float;
varying vec2 fragTexCoord;
varying vec2 fragTexCoord2;
varying vec4 fragColor;
varying vec3 fragNormal;
varying vec3 worldPos;
uniform sampler2D texture0;
uniform vec4 colDiffuse;
uniform vec4 tileSize; // uSize,vSize,atlasCols,atlasRows in UV units
uniform float worldDarkness;
uniform float rainAmount;
uniform float sunset;
uniform vec2 fogRange;
uniform vec3 skyTop;
uniform vec3 skyBottom;
void main() {
    vec2 ts = tileSize.xy;
    vec2 uv;
    if (fragTexCoord2.x > 1.001 || fragTexCoord2.y > 1.001) {
        vec2 tileMin = floor(fragTexCoord / ts) * ts;
        uv = tileMin + fract(fragTexCoord2) * ts;
        uv = clamp(uv, tileMin + ts * 0.003, tileMin + ts * 0.997);
    } else {
        uv = fragTexCoord;
    }
    vec4 tex = texture2D(texture0, uv);
    if (tex.a < 0.1) discard;
    // Vertex colours already carry face shade and stored voxel light; keep the
    // normal contribution subtle so it does not double-darken the atlas.
    float shade = 0.85 + 0.15 * max(dot(fragNormal, normalize(vec3(0.3, 1.0, 0.2))), 0.0);
    vec3 daylight = mix(vec3(1.0), vec3(0.22, 0.26, 0.38), worldDarkness);
    vec3 lit = tex.rgb * fragColor.rgb * shade * daylight;
    if (rainAmount > 0.0) {
        float grey = dot(lit, vec3(0.30, 0.59, 0.11));
        lit = mix(lit, vec3(grey) * 0.65, rainAmount * 0.20);
    }
    float dist = length(worldPos.xz);
    float fog = clamp((dist - fogRange.x) / max(0.001, fogRange.y - fogRange.x), 0.0, 1.0);
    if (fog > 0.0) {
        float rayY = worldPos.y / max(length(worldPos), 0.001);
        vec3 sky = mix(skyBottom, skyTop, smoothstep(0.0, 0.55, rayY));
        float horizon = 1.0 - smoothstep(0.0, 0.5, abs(rayY));
        sky = mix(sky, vec3(1.0, 0.32, 0.10), sunset * horizon * 0.55);
        lit = mix(lit, sky, fog);
    }
    gl_FragColor = vec4(lit, tex.a * fragColor.a) * colDiffuse;
}
"#;

struct TerrainUniforms {
    tile: c_int,
    camera_pos: c_int,
    world_darkness: c_int,
    rain_amount: c_int,
    sunset: c_int,
    fog_range: c_int,
    sky_top: c_int,
    sky_bottom: c_int,
}

unsafe fn load_terrain_shader() -> (Shader, TerrainUniforms) {
    let vs = CString::new(TERRAIN_VS).unwrap();
    let fs = CString::new(TERRAIN_FS).unwrap();
    let shader = LoadShaderFromMemory(vs.as_ptr(), fs.as_ptr());
    let location = |name: &str| {
        let value = CString::new(name).unwrap();
        GetShaderLocation(shader, value.as_ptr())
    };
    (
        shader,
        TerrainUniforms {
            tile: location("tileSize"),
            camera_pos: location("cameraPos"),
            world_darkness: location("worldDarkness"),
            rain_amount: location("rainAmount"),
            sunset: location("sunset"),
            fog_range: location("fogRange"),
            sky_top: location("skyTop"),
            sky_bottom: location("skyBottom"),
        },
    )
}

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

fn point_in_rect(x: f32, y: f32, rect: Rectangle) -> bool {
    x >= rect.x && x <= rect.x + rect.width && y >= rect.y && y <= rect.y + rect.height
}

fn pointer_press() -> Option<Vector2> {
    static WAS_DOWN: std::sync::atomic::AtomicBool = std::sync::atomic::AtomicBool::new(false);
    unsafe {
        let down = GetTouchPointCount() > 0 || IsMouseButtonPressed(MOUSE_BUTTON_LEFT) != 0;
        let was_down = WAS_DOWN.swap(down, std::sync::atomic::Ordering::Relaxed);
        if down && !was_down {
            Some(GetMousePosition())
        } else {
            // Keep edge state for held touch; release when no touch/mouse.
            if !down {
                WAS_DOWN.store(false, std::sync::atomic::Ordering::Relaxed);
            }
            None
        }
    }
}

unsafe fn draw_text_clipped(
    text: &str,
    x: c_int,
    y: c_int,
    max_width: c_int,
    size: c_int,
    color: Color,
) {
    let capacity = (max_width.max(0) as usize) / (size.max(1) as usize / 2 + 1);
    let line: String = text.replace('\0', "").chars().take(capacity).collect();
    if let Ok(line) = CString::new(line) {
        DrawText(line.as_ptr(), x, y, size, color);
    }
}

fn widget_color(color: [u8; 4]) -> Color {
    Color { r: color[0], g: color[1], b: color[2], a: color[3] }
}

/// Normalized widget coordinates (`0.0..=1.0`) are scaled by the window size;
/// larger values are treated as pixel offsets, matching the recovered Lua UI
/// builders where `setPosition(.85, .4)` is a screen fraction.
fn widget_rect(widget: &crate::widgets::Widget, width: c_int, height: c_int) -> Rectangle {
    let scale = |value: f32, extent: c_int| {
        if value.abs() <= 1.0 { value * extent as f32 } else { value }
    };
    let w = scale(widget.width, width).max(1.0);
    let h = scale(widget.height, height).max(1.0);
    Rectangle {
        x: scale(widget.x, width).clamp(0.0, (width as f32 - w).max(0.0)),
        y: scale(widget.y, height).clamp(0.0, (height as f32 - h).max(0.0)),
        width: w,
        height: h,
    }
}

unsafe fn draw_widget(
    widget: &crate::widgets::Widget,
    rect: Rectangle,
    highlighted: bool,
    white: Color,
) {
    let x = rect.x as c_int;
    let y = rect.y as c_int;
    let w = rect.width as c_int;
    let h = rect.height as c_int;
    let color = widget_color(widget.color);
    match widget.kind.as_str() {
        "panel" | "rect" | "image" => {
            DrawRectangle(x, y, w, h, color);
        }
        "button" => {
            let background = if highlighted {
                Color { r: color.r.saturating_add(48), g: color.g.saturating_add(48), b: color.b.saturating_add(48), a: color.a }
            } else {
                color
            };
            DrawRectangle(x, y, w, h, background);
            draw_text_clipped(
                &widget.text,
                x + 6,
                y + (h - 16).max(2) / 2,
                (w - 12).max(0),
                14,
                white,
            );
        }
        "progress" | "bar" | "slider" => {
            DrawRectangle(x, y, w, h, Color { r: 24, g: 28, b: 34, a: 210 });
            let span = (widget.max - widget.min).abs().max(f32::EPSILON);
            let ratio = ((widget.value - widget.min) / span).clamp(0.0, 1.0);
            DrawRectangle(x, y, (w as f32 * ratio) as c_int, h, color);
        }
        "text" | "label" | _ => {
            draw_text_clipped(&widget.text, x + 2, y + 2, (w - 4).max(0), 14, white);
        }
    }
}

unsafe fn draw_hud_widgets(width: c_int, height: c_int) {
    let widgets = crate::widgets::hud_snapshot();
    if widgets.is_empty() {
        return;
    }
    let white = Color { r: 255, g: 255, b: 255, a: 255 };
    let selected_id = crate::widgets::selected_hud_button_id();
    for widget in &widgets {
        let highlighted = selected_id.as_deref() == Some(widget.id.as_str());
        draw_widget(widget, widget_rect(widget, width, height), highlighted, white);
    }
}

fn window_layout(snapshot: &crate::widgets::WindowSnapshot, width: c_int, height: c_int) -> (f32, f32, f32, f32) {
    let panel_w = snapshot.width.min(width.saturating_sub(16) as f32).max(120.0);
    let panel_h = snapshot.height.min(height.saturating_sub(16) as f32).max(80.0);
    let panel_x = ((width as f32 - panel_w) * 0.5).max(4.0);
    let panel_y = ((height as f32 - panel_h) * 0.5).max(4.0);
    (panel_x, panel_y, panel_w, panel_h)
}

unsafe fn draw_open_window(width: c_int, height: c_int) {
    let Some(snapshot) = crate::widgets::open_window_snapshot() else { return };
    let white = Color { r: 255, g: 255, b: 255, a: 255 };
    let (panel_x, panel_y, panel_w, panel_h) = window_layout(&snapshot, width, height);
    DrawRectangle(
        panel_x as c_int,
        panel_y as c_int,
        panel_w as c_int,
        panel_h as c_int,
        Color { r: 12, g: 16, b: 22, a: 230 },
    );
    draw_text_clipped(
        &snapshot.title,
        panel_x as c_int + 12,
        panel_y as c_int + 10,
        (panel_w - 24.0) as c_int,
        18,
        white,
    );
    let interactive: Vec<&crate::widgets::Widget> = snapshot
        .elements
        .iter()
        .filter(|widget| widget.visible && widget.enabled)
        .filter(|widget| matches!(widget.kind.as_str(), "button" | "toggle" | "slider" | "progress"))
        .collect();
    for (index, widget) in snapshot.elements.iter().enumerate() {
        let y = panel_y + 36.0 + index as f32 * 30.0;
        if y + 24.0 > panel_y + panel_h - 6.0 {
            break;
        }
        let rect = Rectangle {
            x: panel_x + 12.0,
            y,
            width: panel_w - 24.0,
            height: 24.0,
        };
        let highlighted = interactive
            .get(snapshot.selection)
            .map(|selected| selected.id == widget.id)
            .unwrap_or(false);
        draw_widget(widget, rect, highlighted, white);
    }
}

use std::mem::ManuallyDrop;

struct ChunkRender {
    mesh: Mesh,
    vertices: ManuallyDrop<Vec<f32>>,
    texcoords: ManuallyDrop<Vec<f32>>,
    texcoords2: ManuallyDrop<Vec<f32>>,
    normals: ManuallyDrop<Vec<f32>>,
    colors: ManuallyDrop<Vec<u8>>,
    indices: ManuallyDrop<Vec<u16>>,
}

struct TerrainView {
    seed: i64,
    chunks: Vec<(i32, i32, ChunkRender)>,
    center_cx: i32,
    center_cz: i32,
    material: Material,
    texture: Texture,
    shader: Shader,
    uniforms: TerrainUniforms,
    atlas: AtlasMap,
    generator: WorldGen,
    player: crate::player::Player,
}

fn atlas_name_to_path(name: &str) -> &'static str {
    match name {
        "stone" => "image/blocks/stone.png",
        "dirt" => "image/blocks/dirt.png",
        "grass_top" => "image/blocks/grass_top.png",
        "grass_side" => "image/blocks/grass_side.png",
        "sand" => "image/blocks/sand.png",
        "gravel" => "image/blocks/gravel.png",
        "log_oak" => "image/blocks/log_oak.png",
        "log_oak_top" => "image/blocks/log_oak_top.png",
        "leaves_oak" => "image/blocks/leaves_oak.png",
        "water_still" => "image/blocks/water_still.png",
        "cobblestone" => "image/blocks/cobblestone.png",
        "planks_oak" => "image/blocks/planks_oak.png",
        "bedrock" => "image/blocks/bedrock.png",
        "gold_ore" => "image/blocks/gold_ore.png",
        "iron_ore" => "image/blocks/iron_ore.png",
        "coal_ore" => "image/blocks/coal_ore.png",
        "glass" => "image/blocks/glass.png",
        "brick" => "image/blocks/brick.png",
        "mossy_cobblestone" => "image/blocks/cobblestone_mossy.png",
        "obsidian" => "image/blocks/obsidian.png",
        "snow" => "image/blocks/snow.png",
        "ice" => "image/blocks/ice.png",
        "clay" => "image/blocks/clay.png",
        "cactus_side" => "image/blocks/cactus_side.png",
        "cactus_top" => "image/blocks/cactus_top.png",
        "sandstone_top" => "image/blocks/sandstone_top.png",
        "sandstone_normal" => "image/blocks/sandstone_normal.png",
        "tallgrass" => "image/blocks/tallgrass.png",
        "flower_rose" => "image/blocks/flower_rose.png",
        "flower_dandelion" => "image/blocks/flower_dandelion.png",
        "mycelium_top" => "image/blocks/mycelium_top.png",
        "mycelium_side" => "image/blocks/mycelium_side.png",
        _ => "image/blocks/stone.png",
    }
}

unsafe fn load_image_asset(path: &str) -> Option<Image> {
    let cpath = CString::new(path).ok()?;
    let mut size: c_int = 0;
    let data = LoadFileData(cpath.as_ptr(), &mut size);
    if data.is_null() || size <= 0 {
        return None;
    }
    let ext = CString::new(".png").ok()?;
    let mut img = LoadImageFromMemory(ext.as_ptr(), data, size);
    UnloadFileData(data);
    if img.data.is_null() || img.width <= 0 || img.height <= 0 {
        return None;
    }
    if img.format != PIXELFORMAT_UNCOMPRESSED_R8G8B8A8 {
        // Fallback: treat as unusable; caller will fill magenta.
        UnloadImage(img);
        return None;
    }
    Some(img)
}

unsafe fn build_atlas() -> (Texture, AtlasMap) {
    let cols = 8i32;
    let rows = ((ATLAS_TEXTURES.len() as i32) + cols - 1) / cols;
    let cell = 16i32;
    let mut atlas_img = GenImageColor(cols * cell, rows * cell, Color { r: 255, g: 0, b: 255, a: 255 });
    let mut map = AtlasMap::new(cols as u32, rows as u32);
    for (i, name) in ATLAS_TEXTURES.iter().enumerate() {
        let col = (i as i32) % cols;
        let row = (i as i32) / cols;
        map.insert(name, col as u32, row as u32);
        let path = atlas_name_to_path(name);
        if let Some(src) = load_image_asset(path) {
            let src_rec = Rectangle { x: 0.0, y: 0.0, width: src.width.min(cell) as f32, height: src.height.min(cell) as f32 };
            let dst_rec = Rectangle { x: (col * cell) as f32, y: (row * cell) as f32, width: cell as f32, height: cell as f32 };
            ImageDraw(&mut atlas_img, src, src_rec, dst_rec, Color { r: 255, g: 255, b: 255, a: 255 });
            UnloadImage(src);
        }
    }
    let tex = LoadTextureFromImage(atlas_img);
    SetTextureFilter(tex, TEXTURE_FILTER_POINT);
    UnloadImage(atlas_img);
    (tex, map)
}

unsafe fn upload_chunk_mesh(data: ChunkMeshData) -> Option<ChunkRender> {
    if data.is_empty() || data.vertices.len() / 3 > u16::MAX as usize {
        return None;
    }
    let mut mesh = Mesh::empty();
    mesh.vertex_count = (data.vertices.len() / 3) as c_int;
    mesh.triangle_count = (data.indices.len() / 3) as c_int;
    let mut vertices = ManuallyDrop::new(data.vertices);
    let mut texcoords = ManuallyDrop::new(data.texcoords);
    let mut texcoords2 = ManuallyDrop::new(data.texcoords2);
    let mut normals = ManuallyDrop::new(data.normals);
    let mut colors = ManuallyDrop::new(data.colors);
    let mut indices = ManuallyDrop::new(data.indices);
    mesh.vertices = vertices.as_mut_ptr();
    mesh.texcoords = texcoords.as_mut_ptr();
    mesh.texcoords2 = texcoords2.as_mut_ptr();
    mesh.normals = normals.as_mut_ptr();
    mesh.colors = colors.as_mut_ptr();
    mesh.indices = indices.as_mut_ptr();
    UploadMesh(&mut mesh, false);
    Some(ChunkRender { mesh, vertices, texcoords, texcoords2, normals, colors, indices })
}

impl TerrainView {
    unsafe fn new(seed: i64) -> Self {
        let (texture, atlas) = build_atlas();
        let (shader, uniforms) = load_terrain_shader();
        let mut material = LoadMaterialDefault();
        material.shader = shader;
        SetMaterialTexture(&mut material, MATERIAL_MAP_DIFFUSE, texture);
        // tileSize = (1/cols, 1/rows, cols, rows)
        let cols = 8.0f32;
        let rows = ((ATLAS_TEXTURES.len() as f32) / cols).ceil();
        let tile = [1.0/cols, 1.0/rows, cols, rows];
        if uniforms.tile >= 0 {
            SetShaderValue(shader, uniforms.tile, tile.as_ptr() as *const c_void, SHADER_UNIFORM_VEC4);
        }
        let generator = WorldGen::new(seed);
        let center_cx = 0;
        let center_cz = 0;
        let player = crate::player::Player::spawn(8.5, 8.5, |x, z| generator.surface_height(x, z));
        let mut view = Self {
            seed,
            chunks: Vec::new(),
            center_cx,
            center_cz,
            material,
            texture,
            shader,
            uniforms,
            atlas,
            generator,
            player,
        };
        view.recenter(center_cx, center_cz);
        view
    }

    unsafe fn unload_render(chunk: ChunkRender) {
        let mut m = chunk.mesh;
        // UploadMesh copied the CPU buffers into GPU memory; clear those
        // pointers so UnloadMesh cannot free them a second time.
        m.vertices = std::ptr::null_mut();
        m.texcoords = std::ptr::null_mut();
        m.texcoords2 = std::ptr::null_mut();
        m.normals = std::ptr::null_mut();
        m.colors = std::ptr::null_mut();
        m.indices = std::ptr::null_mut();
        m.tangents = std::ptr::null_mut();
        m.anim_vertices = std::ptr::null_mut();
        m.anim_normals = std::ptr::null_mut();
        m.bone_ids = std::ptr::null_mut();
        m.bone_weights = std::ptr::null_mut();
        m.bone_matrices = std::ptr::null_mut();
        UnloadMesh(m);
        drop(ManuallyDrop::into_inner(chunk.vertices));
        drop(ManuallyDrop::into_inner(chunk.texcoords));
        drop(ManuallyDrop::into_inner(chunk.texcoords2));
        drop(ManuallyDrop::into_inner(chunk.normals));
        drop(ManuallyDrop::into_inner(chunk.colors));
        drop(ManuallyDrop::into_inner(chunk.indices));
    }

    unsafe fn unload_chunks(&mut self) {
        for (_cx, _cz, chunk) in self.chunks.drain(..) {
            Self::unload_render(chunk);
        }
    }

    /// Server chunks win over generated fallback terrain. The second path is
    /// still needed for local play and for columns the network has not sent.
    fn chunk_mesh_data(&self, chunk_x: i32, chunk_z: i32) -> ChunkMeshData {
        if let Some(chunk) = crate::network::remote_chunk(chunk_x, chunk_z) {
            return mesh_world_chunk(&chunk, &self.atlas);
        }
        let chunk = self.generator.generate(chunk_x, chunk_z);
        let world_chunk = crate::save::WorldChunk::from_generated_with_seed(chunk, self.seed);
        mesh_world_chunk(&world_chunk, &self.atlas)
    }

    /// Re-upload one column after a network Chunk Data / Block Change event.
    unsafe fn replace_chunk(&mut self, chunk_x: i32, chunk_z: i32) {
        let render = upload_chunk_mesh(self.chunk_mesh_data(chunk_x, chunk_z));
        if let Some(index) = self
            .chunks
            .iter()
            .position(|(x, z, _)| *x == chunk_x && *z == chunk_z)
        {
            let (_, _, old) = self.chunks.remove(index);
            Self::unload_render(old);
        }
        if let Some(render) = render {
            self.chunks.push((chunk_x, chunk_z, render));
        }
    }

    /// Regenerate the 3x3 chunk window around a new centre chunk.
    unsafe fn recenter(&mut self, cx: i32, cz: i32) {
        if self.center_cx == cx && self.center_cz == cz && !self.chunks.is_empty() {
            return;
        }
        self.unload_chunks();
        self.center_cx = cx;
        self.center_cz = cz;
        for dx in -1..=1 {
            for dz in -1..=1 {
                let chunk_x = cx + dx;
                let chunk_z = cz + dz;
                let data = self.chunk_mesh_data(chunk_x, chunk_z);
                if let Some(render) = upload_chunk_mesh(data) {
                    self.chunks.push((chunk_x, chunk_z, render));
                }
            }
        }
    }

    unsafe fn unload(&mut self) {
        self.unload_chunks();
        UnloadShader(self.shader);
        self.material.shader.id = 0;
        self.material.shader.locs = std::ptr::null_mut();
        UnloadMaterial(self.material);
        UnloadTexture(self.texture);
    }
}

/// Push the current world clock/weather/environment to the terrain shader.
/// Called every frame so Lua `setTime`/`setWeather`/`setEnvironment` changes are
/// visible without rebuilding the shader or chunks.
unsafe fn apply_environment(terrain: &TerrainView) {
    let env = crate::lighting::Environment::current();
    let fog = [env.fog_start, env.fog_end];
    if terrain.uniforms.world_darkness >= 0 {
        SetShaderValue(terrain.shader, terrain.uniforms.world_darkness, &env.world_darkness as *const f32 as *const c_void, SHADER_UNIFORM_FLOAT);
    }
    if terrain.uniforms.rain_amount >= 0 {
        SetShaderValue(terrain.shader, terrain.uniforms.rain_amount, &env.rain_amount as *const f32 as *const c_void, SHADER_UNIFORM_FLOAT);
    }
    if terrain.uniforms.sunset >= 0 {
        SetShaderValue(terrain.shader, terrain.uniforms.sunset, &env.sunset as *const f32 as *const c_void, SHADER_UNIFORM_FLOAT);
    }
    if terrain.uniforms.fog_range >= 0 {
        SetShaderValue(terrain.shader, terrain.uniforms.fog_range, fog.as_ptr() as *const c_void, SHADER_UNIFORM_VEC2);
    }
    if terrain.uniforms.sky_top >= 0 {
        SetShaderValue(terrain.shader, terrain.uniforms.sky_top, env.sky_top.as_ptr() as *const c_void, SHADER_UNIFORM_VEC3);
    }
    if terrain.uniforms.sky_bottom >= 0 {
        SetShaderValue(terrain.shader, terrain.uniforms.sky_bottom, env.sky_bottom.as_ptr() as *const c_void, SHADER_UNIFORM_VEC3);
    }
}

/// Draw clean-room placeholder bodies for registry entities. Original mob
/// models/animations are still blocked, so these boxes only make server-
/// authoritative players/mobs visible rather than claiming visual parity.
unsafe fn draw_entities() {
    if crate::ui::current_screen() != crate::ui::Screen::World {
        return;
    }
    for entity in crate::entities::all() {
        if !entity.visible {
            continue;
        }
        let body = crate::entities::placeholder(&entity.kind, entity.scale);
        // Registry positions are feet coordinates; raylib cubes are centred.
        let centre = Vector3 {
            x: entity.position[0],
            y: entity.position[1] + body.size[1] * 0.5,
            z: entity.position[2],
        };
        let [r, g, b, a] = body.color;
        DrawCube(centre, body.size[0], body.size[1], body.size[2], Color { r, g, b, a });
    }
}

unsafe fn draw_terrain(terrain: &TerrainView) {
    apply_environment(terrain);
    if terrain.chunks.is_empty() {
        return;
    }
    let (position, target) = if crate::ui::current_screen() == crate::ui::Screen::World {
        let p = &terrain.player;
        let f = p.forward();
        (
            Vector3 { x: p.x, y: p.y, z: p.z },
            Vector3 { x: p.x + f[0] * 8.0, y: p.y + f[1] * 8.0, z: p.z + f[2] * 8.0 },
        )
    } else {
        (
            Vector3 { x: 8.0, y: 90.0, z: 28.0 },
            Vector3 { x: 8.0, y: 64.0, z: 8.0 },
        )
    };
    let camera = Camera3D {
        camera_type: 0,
        position,
        target,
        up: Vector3 { x: 0.0, y: 1.0, z: 0.0 },
        fov: 60.0,
        projection: 0,
        near_plane: 0.1,
        far_plane: 512.0,
    };
    if terrain.uniforms.camera_pos >= 0 {
        let camera_position = [camera.position.x, camera.position.y, camera.position.z];
        SetShaderValue(
            terrain.shader,
            terrain.uniforms.camera_pos,
            camera_position.as_ptr() as *const c_void,
            SHADER_UNIFORM_VEC3,
        );
    }
    BeginMode3D(camera);
    for (cx, cz, chunk) in &terrain.chunks {
        let mut m = Matrix::identity();
        m.m12 = (*cx * 16) as f32;
        m.m14 = (*cz * 16) as f32;
        DrawMesh(chunk.mesh, terrain.material, m);
    }
    draw_entities();
    EndMode3D();
}

fn menu_layout(width: c_int, height: c_int, count: usize) -> (c_int, c_int, c_int) {
    let panel_height = 64 + count as c_int * 44;
    let panel_x = (width - 360).max(4) / 2;
    let panel_y = (height - panel_height).max(48) / 2;
    (panel_x, panel_y, panel_height)
}

unsafe fn draw_menu(width: c_int, height: c_int) {
    let items = crate::ui::menu_items();
    let selected = crate::ui::selected();
    let (panel_x, panel_y, panel_height) = menu_layout(width, height, items.len());
    DrawRectangle(panel_x, panel_y, 360, panel_height, Color { r: 12, g: 18, b: 26, a: 205 });
    draw_centered(&crate::ui::screen_title(), panel_y + 14, width, 24);
    for (index, item) in items.iter().enumerate() {
        let y = panel_y + 58 + index as c_int * 44;
        let rect = Rectangle { x: (panel_x + 16) as f32, y: (y - 6) as f32, width: 328.0, height: 38.0 };
        if index == selected {
            DrawRectangle(rect.x as c_int, rect.y as c_int, rect.width as c_int, rect.height as c_int, Color { r: 64, g: 116, b: 180, a: 255 });
        }
        let estimate = (item.label.chars().count() * 8).min(usize::MAX) as c_int;
        let x = (width - estimate).max(4) / 2;
        if let Ok(label) = CString::new(item.label.replace('\0', "")) {
            DrawText(label.as_ptr(), x, y, 18, Color { r: 255, g: 255, b: 255, a: 255 });
        }
    }
}

fn handle_menu_pointer_at(pointer: Vector2, width: c_int, height: c_int) -> bool {
    let items = crate::ui::menu_items();
    if items.is_empty() { return false; }
    let (panel_x, panel_y, _) = menu_layout(width, height, items.len());
    for (index, _) in items.iter().enumerate() {
        let y = panel_y + 58 + index as c_int * 44;
        let rect = Rectangle { x: (panel_x + 16) as f32, y: (y - 6) as f32, width: 328.0, height: 38.0 };
        if point_in_rect(pointer.x, pointer.y, rect) {
            crate::ui::set_selected(index);
            crate::ui::activate();
            return true;
        }
    }
    false
}

fn handle_hud_pointer_at(pointer: Vector2, width: c_int, height: c_int) -> bool {
    for widget in crate::widgets::hud_snapshot() {
        if !widget.interactive() {
            continue;
        }
        let rect = widget_rect(&widget, width, height);
        if point_in_rect(pointer.x, pointer.y, rect) {
            if let Some(id) = crate::widgets::activate_hud_button_by_id(&widget.id) {
                crate::events::emit(&format!("ui_button_press.{id}"), &[]);
                return true;
            }
        }
    }
    false
}

fn handle_window_pointer_at(pointer: Vector2, width: c_int, height: c_int) -> bool {
    let Some(snapshot) = crate::widgets::open_window_snapshot() else { return false };
    let (panel_x, panel_y, panel_w, panel_h) = window_layout(&snapshot, width, height);
    for (index, widget) in snapshot.elements.iter().enumerate() {
        let y = panel_y + 36.0 + index as f32 * 30.0;
        if y + 24.0 > panel_y + panel_h - 6.0 {
            break;
        }
        let rect = Rectangle {
            x: panel_x + 12.0,
            y,
            width: panel_w - 24.0,
            height: 24.0,
        };
        if widget.interactive() && point_in_rect(pointer.x, pointer.y, rect) {
            if let Some((id, element, value)) = crate::widgets::activate_window_element(&widget.id) {
                crate::events::emit(
                    "window_action",
                    &[
                        ("id", crate::events::Field::from(id.as_str())),
                        ("element", crate::events::Field::from(element.as_str())),
                        ("value", crate::events::Field::Number(value as f64)),
                    ],
                );
                return true;
            }
        }
    }
    false
}

/// Menu navigation uses discrete key presses; the in-world camera uses held
/// keys so movement is smooth between frames.
unsafe fn poll_keyboard() -> crate::player::Controls {
    if crate::ui::current_screen() == crate::ui::Screen::World {
        let window_open = crate::widgets::open_window_snapshot().is_some();
        if IsKeyPressed(KEY_UP) != 0 {
            if window_open {
                crate::widgets::move_selection(-1);
            } else {
                crate::widgets::move_hud_selection(-1);
            }
        }
        if IsKeyPressed(KEY_DOWN) != 0 {
            if window_open {
                crate::widgets::move_selection(1);
            } else {
                crate::widgets::move_hud_selection(1);
            }
        }
        if IsKeyPressed(KEY_ENTER) != 0 {
            if window_open {
                if let Some((id, element, value)) = crate::widgets::activate_selection() {
                    crate::events::emit(
                        "window_action",
                        &[
                            ("id", crate::events::Field::from(id.as_str())),
                            ("element", crate::events::Field::from(element.as_str())),
                            ("value", crate::events::Field::Number(value as f64)),
                        ],
                    );
                }
            } else if let Some(id) = crate::widgets::activate_hud_button() {
                crate::events::emit(&format!("ui_button_press.{id}"), &[]);
            }
        }
        if IsKeyPressed(KEY_ESCAPE) != 0 {
            if window_open {
                if let Some(id) = crate::widgets::close_open_container() {
                    crate::events::emit(
                        "container_close",
                        &[("id", crate::events::Field::from(id.as_str()))],
                    );
                }
            } else {
                crate::ui::back();
            }
        }
        if window_open {
            return crate::player::Controls::default();
        }
        crate::player::Controls {
            forward: IsKeyDown(KEY_W) != 0 || IsKeyDown(KEY_UP) != 0,
            back: IsKeyDown(KEY_S) != 0,
            left: IsKeyDown(KEY_A) != 0,
            right: IsKeyDown(KEY_D) != 0,
            jump: IsKeyDown(KEY_SPACE) != 0,
            sprint: IsKeyDown(KEY_LEFT_SHIFT) != 0,
            look_left: IsKeyDown(KEY_LEFT) != 0,
            look_right: IsKeyDown(KEY_RIGHT) != 0,
            look_up: false,
            look_down: false,
        }
    } else {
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
        crate::player::Controls::default()
    }
}

/// Publish live session notifications to Lua on the render thread. The worker
/// never touches the VM, so listeners stay on the single Lua-owning thread.
fn pump_network(terrain: &mut TerrainView) {
    use crate::network::PlayEvent;

    for event in crate::network::drain_events() {
        match event {
            PlayEvent::Status(info) => {
                let online = info.phase == crate::network::SessionPhase::Online;
                let detail = if online {
                    format!("{} ({} ms)", info.server_id, info.latency_ms)
                } else if info.phase == crate::network::SessionPhase::Connecting {
                    String::new()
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
            PlayEvent::Chat { sender, message } => {
                crate::events::emit(
                    "chat_receive",
                    &[
                        ("sender", crate::events::Field::from(sender.as_str())),
                        ("message", crate::events::Field::from(message.as_str())),
                        ("text", crate::events::Field::from(message.as_str())),
                    ],
                );
                let line = if sender.is_empty() {
                    message
                } else {
                    format!("<{sender}> {message}")
                };
                crate::chat::print(&line);
            }
            PlayEvent::LocalPlayer { entity_id } => {
                crate::events::emit(
                    "player_local",
                    &[("entity_id", crate::events::Field::Number(entity_id as f64))],
                );
            }
            PlayEvent::PlayerJoin { name, entity_id } => {
                crate::events::emit(
                    "player_join",
                    &[
                        ("name", crate::events::Field::from(name.as_str())),
                        ("entity_id", crate::events::Field::Number(entity_id as f64)),
                    ],
                );
            }
            PlayEvent::PlayerLeave { name } => {
                crate::events::emit("player_leave", &[("name", crate::events::Field::from(name.as_str()))]);
            }
            PlayEvent::Chunk { x, z } => {
                // The worker already stored the authoritative column. Remesh
                // only this one instead of rebuilding the whole 3x3 window.
                unsafe { terrain.replace_chunk(x, z) };
                crate::events::emit(
                    "chunk_load",
                    &[
                        ("x", crate::events::Field::Number(x as f64)),
                        ("z", crate::events::Field::Number(z as f64)),
                    ],
                );
            }
            PlayEvent::ChunkUnload { x, z } => {
                unsafe { terrain.replace_chunk(x, z) };
                crate::events::emit(
                    "chunk_unload",
                    &[
                        ("x", crate::events::Field::Number(x as f64)),
                        ("z", crate::events::Field::Number(z as f64)),
                    ],
                );
            }
            PlayEvent::BlockChange { x, y, z, state } => {
                let chunk_x = x.div_euclid(16);
                let chunk_z = z.div_euclid(16);
                unsafe { terrain.replace_chunk(chunk_x, chunk_z) };
                crate::events::emit(
                    "block_update",
                    &[
                        ("x", crate::events::Field::Number(x as f64)),
                        ("y", crate::events::Field::Number(y as f64)),
                        ("z", crate::events::Field::Number(z as f64)),
                        ("state", crate::events::Field::Number(state as f64)),
                    ],
                );
            }
            PlayEvent::BlockEntity { x, y, z, id } => {
                crate::events::emit(
                    "block_entity_load",
                    &[
                        ("x", crate::events::Field::Number(x as f64)),
                        ("y", crate::events::Field::Number(y as f64)),
                        ("z", crate::events::Field::Number(z as f64)),
                        ("id", crate::events::Field::from(id.as_str())),
                    ],
                );
            }
            PlayEvent::EntitySpawn { id, kind, x, y, z } => {
                let entity = crate::entities::upsert(id as u64, &kind, [x as f32, y as f32, z as f32]);
                crate::events::emit(
                    "entity_spawn",
                    &[
                        ("id", crate::events::Field::Number(id as f64)),
                        ("kind", crate::events::Field::from(entity.kind.as_str())),
                        ("x", crate::events::Field::Number(x)),
                        ("y", crate::events::Field::Number(y)),
                        ("z", crate::events::Field::Number(z)),
                    ],
                );
            }
            PlayEvent::EntityMove { id, x, y, z, yaw, pitch } => {
                crate::entities::set_position(id as u64, [x as f32, y as f32, z as f32]);
                if let Some(yaw) = yaw {
                    crate::entities::set_rotation(id as u64, [yaw, pitch.unwrap_or(0.0), 0.0]);
                }
                crate::events::emit(
                    "entity_move",
                    &[
                        ("id", crate::events::Field::Number(id as f64)),
                        ("x", crate::events::Field::Number(x)),
                        ("y", crate::events::Field::Number(y)),
                        ("z", crate::events::Field::Number(z)),
                    ],
                );
            }
            PlayEvent::EntityRemove { id } => {
                crate::entities::remove(id as u64);
                crate::events::emit(
                    "entity_remove",
                    &[("id", crate::events::Field::Number(id as f64))],
                );
            }
            PlayEvent::PlayerPosition { x, y, z, yaw, pitch, teleport_id } => {
                let player = &mut terrain.player;
                player.x = x as f32;
                // Protocol Y is feet height; the renderer camera uses eyes.
                player.y = (y + 1.62) as f32;
                player.z = z as f32;
                player.yaw = (180.0 - yaw).to_radians();
                player.pitch = (-pitch).to_radians();
                player.vertical_velocity = 0.0;
                player.on_ground = true;
                crate::events::emit(
                    "player_position",
                    &[
                        ("x", crate::events::Field::Number(x)),
                        ("y", crate::events::Field::Number(y)),
                        ("z", crate::events::Field::Number(z)),
                        ("teleport_id", crate::events::Field::Number(teleport_id as f64)),
                    ],
                );
            }
            PlayEvent::TimeUpdate { world_age, time_of_day } => {
                crate::save::set_world_time(time_of_day);
                crate::events::emit(
                    "time_update",
                    &[
                        ("world_age", crate::events::Field::Number(world_age as f64)),
                        ("time_of_day", crate::events::Field::Number(time_of_day as f64)),
                    ],
                );
            }
            PlayEvent::HealthUpdate { health, food, saturation } => {
                crate::events::emit(
                    "player_health",
                    &[
                        ("health", crate::events::Field::Number(health as f64)),
                        ("food", crate::events::Field::Number(food as f64)),
                        ("saturation", crate::events::Field::Number(saturation as f64)),
                    ],
                );
            }
            PlayEvent::Respawn { dimension, difficulty, gamemode, level_type } => {
                crate::events::emit(
                    "player_respawn",
                    &[
                        ("dimension", crate::events::Field::Number(dimension as f64)),
                        ("difficulty", crate::events::Field::Number(difficulty as f64)),
                        ("gamemode", crate::events::Field::Number(gamemode as f64)),
                        ("level_type", crate::events::Field::from(level_type.as_str())),
                    ],
                );
            }
            PlayEvent::HeldItemChange { slot } => {
                crate::events::emit(
                    "held_item_change",
                    &[("slot", crate::events::Field::Number(slot as f64))],
                );
            }
            PlayEvent::ExperienceUpdate { experience_bar, level, total_experience } => {
                crate::events::emit(
                    "player_experience",
                    &[
                        ("bar", crate::events::Field::Number(experience_bar as f64)),
                        ("level", crate::events::Field::Number(level as f64)),
                        ("total", crate::events::Field::Number(total_experience as f64)),
                    ],
                );
            }
            PlayEvent::EntityStatus { entity_id, status } => {
                crate::events::emit(
                    "entity_status",
                    &[
                        ("entity_id", crate::events::Field::Number(entity_id as f64)),
                        ("status", crate::events::Field::Number(status as f64)),
                    ],
                );
            }
            PlayEvent::GameState { reason, value } => {
                crate::events::emit(
                    "game_state_change",
                    &[
                        ("reason", crate::events::Field::Number(reason as f64)),
                        ("value", crate::events::Field::Number(value as f64)),
                    ],
                );
            }
            PlayEvent::EntityHeadRotation { entity_id, head_yaw } => {
                crate::events::emit(
                    "entity_head_rotation",
                    &[
                        ("entity_id", crate::events::Field::Number(entity_id as f64)),
                        ("head_yaw", crate::events::Field::Number(head_yaw as f64)),
                    ],
                );
            }
            PlayEvent::EntityAttach { entity_id, vehicle_id, leash } => {
                crate::events::emit(
                    "entity_attach",
                    &[
                        ("entity_id", crate::events::Field::Number(entity_id as f64)),
                        ("vehicle_id", crate::events::Field::Number(vehicle_id as f64)),
                        ("leash", crate::events::Field::Bool(leash)),
                    ],
                );
            }
            PlayEvent::EntityPassengers { vehicle_id, passengers } => {
                let passenger_str = passengers.iter().map(|id| id.to_string()).collect::<Vec<_>>().join(",");
                crate::events::emit(
                    "entity_passengers",
                    &[
                        ("vehicle_id", crate::events::Field::Number(vehicle_id as f64)),
                        ("passengers", crate::events::Field::from(passenger_str.as_str())),
                    ],
                );
            }
            PlayEvent::EntityAnimation { entity_id, animation } => {
                crate::events::emit(
                    "entity_animation",
                    &[
                        ("entity_id", crate::events::Field::Number(entity_id as f64)),
                        ("animation", crate::events::Field::Number(animation as f64)),
                    ],
                );
            }
            PlayEvent::EntityVelocity { entity_id, velocity } => {
                crate::events::emit(
                    "entity_velocity",
                    &[
                        ("entity_id", crate::events::Field::Number(entity_id as f64)),
                        ("vx", crate::events::Field::Number(velocity[0])),
                        ("vy", crate::events::Field::Number(velocity[1])),
                        ("vz", crate::events::Field::Number(velocity[2])),
                    ],
                );
            }
            PlayEvent::CollectItem { collected_entity_id, collector_entity_id, count } => {
                crate::events::emit(
                    "item_collect",
                    &[
                        ("collected_entity_id", crate::events::Field::Number(collected_entity_id as f64)),
                        ("collector_entity_id", crate::events::Field::Number(collector_entity_id as f64)),
                        ("count", crate::events::Field::Number(count as f64)),
                    ],
                );
            }
            PlayEvent::EntityEquipment { entity_id, slot, item } => {
                let (item_id, count, damage) = item.unwrap_or((-1, 0, 0));
                crate::events::emit(
                    "entity_equipment",
                    &[
                        ("entity_id", crate::events::Field::Number(entity_id as f64)),
                        ("slot", crate::events::Field::Number(slot as f64)),
                        ("item_id", crate::events::Field::Number(item_id as f64)),
                        ("count", crate::events::Field::Number(count as f64)),
                        ("damage", crate::events::Field::Number(damage as f64)),
                    ],
                );
            }
            PlayEvent::EntityEffect { entity_id, effect_id, amplifier, duration, show_particles } => {
                crate::events::emit(
                    "entity_effect",
                    &[
                        ("entity_id", crate::events::Field::Number(entity_id as f64)),
                        ("effect_id", crate::events::Field::Number(effect_id as f64)),
                        ("amplifier", crate::events::Field::Number(amplifier as f64)),
                        ("duration", crate::events::Field::Number(duration as f64)),
                        ("show_particles", crate::events::Field::Bool(show_particles)),
                    ],
                );
            }
            PlayEvent::RemoveEntityEffect { entity_id, effect_id } => {
                crate::events::emit(
                    "entity_effect_remove",
                    &[
                        ("entity_id", crate::events::Field::Number(entity_id as f64)),
                        ("effect_id", crate::events::Field::Number(effect_id as f64)),
                    ],
                );
            }
            PlayEvent::NamedSound { name, category, x, y, z, volume, pitch } => {
                let id = format!("named:{}", name.replace(':', "_"));
                let mut options = crate::audio::PlayOptions::new();
                options.volume = volume;
                options.pitch = pitch;
                options.position = Some([x as f32, y as f32, z as f32]);
                options.max_distance = 64.0;
                if let Ok(mut engine) = crate::audio::engine().lock() {
                    let _ = engine.play(&id, &options);
                }
                crate::events::emit(
                    "sound_effect",
                    &[
                        ("name", crate::events::Field::from(name.as_str())),
                        ("category", crate::events::Field::Number(category as f64)),
                        ("x", crate::events::Field::Number(x)),
                        ("y", crate::events::Field::Number(y)),
                        ("z", crate::events::Field::Number(z)),
                        ("volume", crate::events::Field::Number(volume as f64)),
                        ("pitch", crate::events::Field::Number(pitch as f64)),
                    ],
                );
            }
            PlayEvent::SoundEffect { sound_id, category, x, y, z, volume, pitch } => {
                crate::events::emit(
                    "sound_effect",
                    &[
                        ("sound_id", crate::events::Field::Number(sound_id as f64)),
                        ("category", crate::events::Field::Number(category as f64)),
                        ("x", crate::events::Field::Number(x)),
                        ("y", crate::events::Field::Number(y)),
                        ("z", crate::events::Field::Number(z)),
                        ("volume", crate::events::Field::Number(volume as f64)),
                        ("pitch", crate::events::Field::Number(pitch as f64)),
                    ],
                );
            }
            PlayEvent::UseBed { entity_id, x, y, z } => {
                crate::events::emit(
                    "entity_use_bed",
                    &[
                        ("entity_id", crate::events::Field::Number(entity_id as f64)),
                        ("x", crate::events::Field::Number(x as f64)),
                        ("y", crate::events::Field::Number(y as f64)),
                        ("z", crate::events::Field::Number(z as f64)),
                    ],
                );
            }
            PlayEvent::Camera { camera_id } => {
                crate::events::emit(
                    "camera_set",
                    &[("camera_id", crate::events::Field::Number(camera_id as f64))],
                );
            }
            PlayEvent::SetCooldown { item_id, ticks } => {
                crate::events::emit(
                    "item_cooldown",
                    &[
                        ("item_id", crate::events::Field::Number(item_id as f64)),
                        ("ticks", crate::events::Field::Number(ticks as f64)),
                    ],
                );
            }
            PlayEvent::PlayerListHeader { header, footer } => {
                crate::events::emit(
                    "playerlist_header",
                    &[
                        ("header", crate::events::Field::from(header.as_str())),
                        ("footer", crate::events::Field::from(footer.as_str())),
                    ],
                );
            }
            PlayEvent::CombatEvent { event, duration, player_id, entity_id, message } => {
                crate::events::emit(
                    "combat_event",
                    &[
                        ("event", crate::events::Field::Number(event as f64)),
                        ("duration", crate::events::Field::Number(duration as f64)),
                        ("player_id", crate::events::Field::Number(player_id as f64)),
                        ("entity_id", crate::events::Field::Number(entity_id as f64)),
                        ("message", crate::events::Field::from(message.as_str())),
                    ],
                );
            }
            PlayEvent::Title { action, text, fade_in, stay, fade_out } => {
                crate::events::emit(
                    "title",
                    &[
                        ("action", crate::events::Field::Number(action as f64)),
                        ("text", crate::events::Field::from(text.as_str())),
                        ("fade_in", crate::events::Field::Number(fade_in as f64)),
                        ("stay", crate::events::Field::Number(stay as f64)),
                        ("fade_out", crate::events::Field::Number(fade_out as f64)),
                    ],
                );
            }
            PlayEvent::WorldBorder { action, x, z, old_radius, new_radius, speed, portal_teleport_boundary, warning_time, warning_blocks } => {
                crate::events::emit(
                    "world_border",
                    &[
                        ("action", crate::events::Field::Number(action as f64)),
                        ("x", crate::events::Field::Number(x)),
                        ("z", crate::events::Field::Number(z)),
                        ("old_radius", crate::events::Field::Number(old_radius)),
                        ("new_radius", crate::events::Field::Number(new_radius)),
                        ("speed", crate::events::Field::Number(speed as f64)),
                        ("portal_teleport_boundary", crate::events::Field::Number(portal_teleport_boundary as f64)),
                        ("warning_time", crate::events::Field::Number(warning_time as f64)),
                        ("warning_blocks", crate::events::Field::Number(warning_blocks as f64)),
                    ],
                );
            }
            PlayEvent::OpenWindow { window_id, inventory_type, title, slot_count } => {
                crate::events::emit("window_open", &[
                    ("window_id", crate::events::Field::Number(window_id as f64)),
                    ("inventory_type", crate::events::Field::from(inventory_type.as_str())),
                    ("title", crate::events::Field::from(title.as_str())),
                    ("slot_count", crate::events::Field::Number(slot_count as f64)),
                ]);
            }
            PlayEvent::CloseWindow { window_id } => {
                crate::events::emit("window_close", &[("window_id", crate::events::Field::Number(window_id as f64))]);
            }
            PlayEvent::SetSlot { window_id, slot, item } => {
                let (item_id, count, damage) = item.unwrap_or((-1, 0, 0));
                crate::events::emit("window_set_slot", &[
                    ("window_id", crate::events::Field::Number(window_id as f64)),
                    ("slot", crate::events::Field::Number(slot as f64)),
                    ("item_id", crate::events::Field::Number(item_id as f64)),
                    ("count", crate::events::Field::Number(count as f64)),
                    ("damage", crate::events::Field::Number(damage as f64)),
                ]);
            }
            PlayEvent::WindowItems { window_id, count } => {
                crate::events::emit("window_items", &[
                    ("window_id", crate::events::Field::Number(window_id as f64)),
                    ("count", crate::events::Field::Number(count as f64)),
                ]);
            }
            PlayEvent::WindowProperty { window_id, property, value } => {
                crate::events::emit("window_property", &[
                    ("window_id", crate::events::Field::Number(window_id as f64)),
                    ("property", crate::events::Field::Number(property as f64)),
                    ("value", crate::events::Field::Number(value as f64)),
                ]);
            }
            PlayEvent::ConfirmTransaction { window_id, action, accepted } => {
                crate::events::emit("window_confirm", &[
                    ("window_id", crate::events::Field::Number(window_id as f64)),
                    ("action", crate::events::Field::Number(action as f64)),
                    ("accepted", crate::events::Field::Bool(accepted)),
                ]);
            }
            PlayEvent::BlockAction { x, y, z, byte1, byte2, block_id } => {
                crate::events::emit("block_action", &[
                    ("x", crate::events::Field::Number(x as f64)),
                    ("y", crate::events::Field::Number(y as f64)),
                    ("z", crate::events::Field::Number(z as f64)),
                    ("byte1", crate::events::Field::Number(byte1 as f64)),
                    ("byte2", crate::events::Field::Number(byte2 as f64)),
                    ("block_id", crate::events::Field::Number(block_id as f64)),
                ]);
            }
            PlayEvent::BlockBreakAnimation { entity_id, x, y, z, stage } => {
                crate::events::emit("block_break_animation", &[
                    ("entity_id", crate::events::Field::Number(entity_id as f64)),
                    ("x", crate::events::Field::Number(x as f64)),
                    ("y", crate::events::Field::Number(y as f64)),
                    ("z", crate::events::Field::Number(z as f64)),
                    ("stage", crate::events::Field::Number(stage as f64)),
                ]);
            }
            PlayEvent::WorldEvent { effect_id, x, y, z, data, global } => {
                crate::events::emit("world_event", &[
                    ("effect_id", crate::events::Field::Number(effect_id as f64)),
                    ("x", crate::events::Field::Number(x as f64)),
                    ("y", crate::events::Field::Number(y as f64)),
                    ("z", crate::events::Field::Number(z as f64)),
                    ("data", crate::events::Field::Number(data as f64)),
                    ("global", crate::events::Field::Bool(global)),
                ]);
            }
            PlayEvent::Explosion { x, y, z, strength, records, motion } => {
                crate::events::emit("explosion", &[
                    ("x", crate::events::Field::Number(x as f64)),
                    ("y", crate::events::Field::Number(y as f64)),
                    ("z", crate::events::Field::Number(z as f64)),
                    ("strength", crate::events::Field::Number(strength as f64)),
                    ("records", crate::events::Field::Number(records as f64)),
                    ("motion_x", crate::events::Field::Number(motion[0] as f64)),
                    ("motion_y", crate::events::Field::Number(motion[1] as f64)),
                    ("motion_z", crate::events::Field::Number(motion[2] as f64)),
                ]);
            }
            PlayEvent::BossBar { uuid, action, title, health, color, division, flags } => {
                crate::events::emit("boss_bar", &[
                    ("uuid", crate::events::Field::from(uuid.as_str())),
                    ("action", crate::events::Field::Number(action as f64)),
                    ("title", crate::events::Field::from(title.as_str())),
                    ("health", crate::events::Field::Number(health as f64)),
                    ("color", crate::events::Field::Number(color as f64)),
                    ("division", crate::events::Field::Number(division as f64)),
                    ("flags", crate::events::Field::Number(flags as f64)),
                ]);
            }
            PlayEvent::Particle { particle_id, long_distance, x, y, z, count } => {
                crate::events::emit("particle", &[
                    ("particle_id", crate::events::Field::Number(particle_id as f64)),
                    ("long_distance", crate::events::Field::Bool(long_distance)),
                    ("x", crate::events::Field::Number(x as f64)),
                    ("y", crate::events::Field::Number(y as f64)),
                    ("z", crate::events::Field::Number(z as f64)),
                    ("count", crate::events::Field::Number(count as f64)),
                ]);
            }
            PlayEvent::EntityProperties { entity_id, properties, modifiers } => {
                crate::events::emit("entity_properties", &[
                    ("entity_id", crate::events::Field::Number(entity_id as f64)),
                    ("properties", crate::events::Field::Number(properties as f64)),
                    ("modifiers", crate::events::Field::Number(modifiers as f64)),
                ]);
            }
            PlayEvent::VehicleMove { x, y, z, yaw, pitch } => {
                crate::events::emit("vehicle_move", &[
                    ("x", crate::events::Field::Number(x)),
                    ("y", crate::events::Field::Number(y)),
                    ("z", crate::events::Field::Number(z)),
                    ("yaw", crate::events::Field::Number(yaw as f64)),
                    ("pitch", crate::events::Field::Number(pitch as f64)),
                ]);
            }
            PlayEvent::Disconnect { reason } => {
                crate::events::emit(
                    "network_disconnect",
                    &[("reason", crate::events::Field::from(reason.as_str()))],
                );
                crate::chat::print(&format!("Disconnected: {reason}"));
            }
        }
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
        let mut tick_accumulator = 0.0f64;
        let mut position_timer = 0.0f64;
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
            let controls = poll_keyboard();
            pump_network(&mut terrain);
            let online = crate::network::session_info()
                .map(|info| info.phase == crate::network::SessionPhase::Online)
                .unwrap_or(false);
            if crate::ui::current_screen() == crate::ui::Screen::World && !online {
                // Minecraft runs at 20 TPS; accumulate elapsed time instead of
                // assuming a fixed frame rate. Online worlds follow the server
                // Time Update packet instead of the local clock.
                tick_accumulator += dt.min(0.25) * 20.0;
                let ticks = tick_accumulator.floor() as i64;
                if ticks > 0 {
                    crate::save::advance_world_time(ticks);
                    tick_accumulator -= ticks as f64;
                }
            }

            let seed = crate::worldgen_bridge::current_seed();
            if terrain.seed != seed {
                terrain.unload();
                terrain = TerrainView::new(seed);
            }
            if crate::ui::current_screen() == crate::ui::Screen::World {
                {
                    let TerrainView { generator, player, .. } = &mut terrain;
                    crate::player::update(player, controls, dt as f32, |x, z| {
                        crate::network::remote_surface_height(x as f64, z as f64)
                            .unwrap_or_else(|| generator.surface_height(x, z))
                    });
                }
                if online {
                    // Vanilla clients send a movement packet roughly every
                    // 100 ms even while standing still.
                    position_timer += dt;
                    if position_timer >= 0.1 {
                        position_timer = 0.0;
                        let player = &terrain.player;
                        let yaw = (180.0 - player.yaw.to_degrees()).rem_euclid(360.0);
                        let pitch = -player.pitch.to_degrees();
                        crate::network::send_player_position(
                            player.x as f64,
                            player.y as f64,
                            player.z as f64,
                            yaw,
                            pitch,
                            player.on_ground,
                        );
                    }
                }
                let player_cx = (terrain.player.x / 16.0).floor() as i32;
                let player_cz = (terrain.player.z / 16.0).floor() as i32;
                terrain.recenter(player_cx, player_cz);
            }

            let width = GetScreenWidth();
            let height = GetScreenHeight();
            if let Some(pointer) = pointer_press() {
                let mut pointer_consumed = handle_window_pointer_at(pointer, width, height);
                if !pointer_consumed {
                    pointer_consumed = handle_hud_pointer_at(pointer, width, height);
                }
                if !pointer_consumed && crate::ui::current_screen() != crate::ui::Screen::MainMenu {
                    let _ = handle_menu_pointer_at(pointer, width, height);
                }
            }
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
            draw_hud_widgets(width, height);
            draw_open_window(width, height);
            if let Some(toast) = crate::ui::recent().last() {
                draw_line(toast, 12, height.saturating_sub(28), width);
            }
            EndDrawing();
            frame += 1;
        }
        crate::events::emit("lifecycle_disable", &[]);
        let _ = crate::settings::flush();
        terrain.unload();
        drop(lua_vm);
        crate::audio::close_for_android();
        CloseWindow();
    }
    0
}






