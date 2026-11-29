//! Sound registry and positional playback for the recovered `g.audio` API.
//!
//! The original binary links raylib `raudio`/miniaudio and looks for
//! `/sounds.json` on the device. The APK itself ships only `assets/sound/**`,
//! so this module supports both sources:
//!
//! * a `sounds.json` manifest (filesystem on host, AssetManager on Android);
//! * sounds registered from Lua via `g.audio.register` (`SoundDefinition`);
//! * direct `sound/...` paths used by `pm.Sounds`.
//!
//! Pure parsing/spatial math is tested on the host. Actual mixing stays behind
//! a small hidden C bridge into raylib, so no extra dynamic exports appear.

use std::collections::BTreeMap;
#[cfg(target_os = "android")]
use std::ffi::{c_char, c_int, CString};
#[cfg(target_os = "android")]
use std::ptr;
use std::sync::{Mutex, OnceLock};

#[derive(Debug, Clone, PartialEq)]
pub struct SoundDef {
    pub id: String,
    pub path: String,
    pub volume: f32,
    pub pitch: f32,
}

#[derive(Debug, Clone, PartialEq, Default)]
pub struct PlayOptions {
    pub volume: f32,
    pub pitch: f32,
    pub position: Option<[f32; 3]>,
    pub listener: Option<[f32; 3]>,
    pub listener_yaw: f32,
    pub max_distance: f32,
}

impl PlayOptions {
    pub fn new() -> Self {
        Self {
            volume: 1.0,
            pitch: 1.0,
            ..Self::default()
        }
    }
}

#[derive(Debug, Clone, PartialEq)]
pub struct PlayCall {
    pub index: u32,
    pub volume: f32,
    pub pitch: f32,
    pub pan: f32,
}

/// Backend boundary: unit tests use `NullBackend`, Android uses raylib.
pub trait Backend: Send {
    fn init(&mut self) {}
    fn load(&mut self, index: u32, path: &str) -> bool;
    fn play(&mut self, index: u32, volume: f32, pitch: f32, pan: f32);
    fn stop(&mut self, _index: u32) {}
    #[allow(dead_code)] // used by the Android renderer teardown
    fn close(&mut self) {}
    fn calls(&self) -> Vec<PlayCall> {
        Vec::new()
    }
}

#[derive(Default)]
pub struct NullBackend {
    pub initialized: bool,
    pub loads: Vec<(u32, String)>,
    pub calls: Vec<PlayCall>,
    pub stops: Vec<u32>,
}

impl Backend for NullBackend {
    fn init(&mut self) {
        self.initialized = true;
    }

    fn load(&mut self, index: u32, path: &str) -> bool {
        self.loads.push((index, path.to_owned()));
        true
    }

    fn play(&mut self, index: u32, volume: f32, pitch: f32, pan: f32) {
        self.calls.push(PlayCall { index, volume, pitch, pan });
    }

    fn stop(&mut self, index: u32) {
        self.stops.push(index);
    }

    fn calls(&self) -> Vec<PlayCall> {
        self.calls.clone()
    }
}

pub struct AudioEngine {
    defs: Vec<SoundDef>,
    indices: BTreeMap<String, u32>,
    listener: [f32; 3],
    #[allow(dead_code)] // set by upcoming gameplay listener updates
    listener_yaw: f32,
    backend: Box<dyn Backend>,
}

impl AudioEngine {
    pub fn new(backend: Box<dyn Backend>) -> Self {
        Self {
            defs: Vec::new(),
            indices: BTreeMap::new(),
            listener: [0.0; 3],
            listener_yaw: 0.0,
            backend,
        }
    }

    #[allow(dead_code)] // wired to the local player by the gameplay slice
    pub fn set_listener(&mut self, position: [f32; 3], yaw: f32) {
        self.listener = position;
        self.listener_yaw = yaw;
    }

    /// Register (or replace) a sound definition and load it in the backend.
    /// Returns the stable numeric index used by the native audio bridge.
    pub fn register(&mut self, id: &str, path: &str, volume: f32, pitch: f32) -> u32 {
        let index = match self.indices.get(id) {
            Some(&index) => index,
            None => {
                let index = self.defs.len() as u32;
                self.indices.insert(id.to_owned(), index);
                self.defs.push(SoundDef {
                    id: id.to_owned(),
                    path: String::new(),
                    volume: 1.0,
                    pitch: 1.0,
                });
                index
            }
        };
        let def = &mut self.defs[index as usize];
        def.path = path.to_owned();
        def.volume = volume;
        def.pitch = pitch;
        self.backend.load(index, path);
        index
    }

    /// Play a registered id. Unknown ids that look like `sound/...` paths are
    /// auto-registered, which keeps the recovered `pm.Sounds` constants usable.
    pub fn play(&mut self, id: &str, options: &PlayOptions) -> bool {
        if !self.indices.contains_key(id) && looks_like_sound_path(id) {
            self.register(id, id, 1.0, 1.0);
        }
        let Some(&index) = self.indices.get(id) else {
            return false;
        };
        let def = self.defs[index as usize].clone();
        let listener = options.listener.unwrap_or(self.listener);
        let yaw = options.listener_yaw;
        let mut volume = options.volume * def.volume;
        let mut pan = 0.5;
        if let Some(position) = options.position {
            let delta = [position[0] - listener[0], position[2] - listener[2]];
            let distance = (delta[0] * delta[0] + delta[1] * delta[1]).sqrt();
            volume *= distance_attenuation(distance, options.max_distance);
            pan = spatial_pan(delta[0], delta[1], yaw);
        }
        self.backend.play(
            index,
            volume.clamp(0.0, 1.0),
            (options.pitch * def.pitch).max(0.01),
            pan,
        );
        true
    }

    pub fn stop(&mut self, id: &str) -> bool {
        let Some(&index) = self.indices.get(id) else {
            return false;
        };
        self.backend.stop(index);
        true
    }

    /// Load every sound described by a `sounds.json` document.
    pub fn load_manifest(&mut self, json: &str) -> Result<usize, String> {
        let defs = parse_sound_defs(json)?;
        let count = defs.len();
        for def in defs {
            self.register(&def.id, &def.path, def.volume, def.pitch);
        }
        Ok(count)
    }

    pub fn len(&self) -> usize {
        self.defs.len()
    }

    #[allow(dead_code)]
    pub fn is_empty(&self) -> bool {
        self.defs.is_empty()
    }

    pub fn backend_calls(&self) -> Vec<PlayCall> {
        self.backend.calls()
    }
}

impl Default for AudioEngine {
    fn default() -> Self {
        Self::new(Box::new(NullBackend::default()))
    }
}

fn looks_like_sound_path(id: &str) -> bool {
    id.starts_with("sound/")
        || id.ends_with(".wav")
        || id.ends_with(".ogg")
        || id.starts_with("note/")
        || id.starts_with("mob/")
        || id.starts_with("step/")
}

/// Linear falloff to `max_distance`. A non-positive radius means no falloff.
pub fn distance_attenuation(distance: f32, max_distance: f32) -> f32 {
    if max_distance <= 0.0 {
        return 1.0;
    }
    (1.0 - distance / max_distance).clamp(0.0, 1.0)
}

/// Convert a listener-relative X/Z offset into raylib's 0.0..1.0 pan value
/// (0.5 is centre). yaw == 0 faces -Z, so +X is right.
pub fn spatial_pan(dx: f32, dz: f32, yaw: f32) -> f32 {
    let right_x = yaw.cos();
    let right_z = -yaw.sin();
    let side = dx * right_x + dz * right_z;
    (0.5 + 0.5 * side / (side.abs() + 4.0)).clamp(0.0, 1.0)
}

// ---------------------------------------------------------------------------
// Minimal JSON reader (no third-party dependency needed for sound manifests).
// ---------------------------------------------------------------------------

#[derive(Debug, Clone, PartialEq)]
enum Json {
    Null,
    Bool(bool),
    Number(f64),
    String(String),
    Array(Vec<Json>),
    Object(BTreeMap<String, Json>),
}

struct JsonParser<'a> {
    bytes: &'a [u8],
    pos: usize,
}

impl<'a> JsonParser<'a> {
    fn new(text: &'a str) -> Self {
        Self { bytes: text.as_bytes(), pos: 0 }
    }

    fn skip_ws(&mut self) {
        while self.pos < self.bytes.len() && self.bytes[self.pos].is_ascii_whitespace() {
            self.pos += 1;
        }
    }

    fn parse(mut self) -> Result<Json, String> {
        let value = self.value()?;
        self.skip_ws();
        if self.pos != self.bytes.len() {
            return Err(format!("trailing JSON data at byte {}", self.pos));
        }
        Ok(value)
    }

    fn value(&mut self) -> Result<Json, String> {
        self.skip_ws();
        let byte = *self.bytes.get(self.pos).ok_or("unexpected end of JSON")?;
        match byte {
            b'{' => self.object(),
            b'[' => self.array(),
            b'"' => Ok(Json::String(self.string()?)),
            b't' => {
                self.expect(b"true")?;
                Ok(Json::Bool(true))
            }
            b'f' => {
                self.expect(b"false")?;
                Ok(Json::Bool(false))
            }
            b'n' => {
                self.expect(b"null")?;
                Ok(Json::Null)
            }
            b'-' | b'0'..=b'9' => self.number(),
            other => Err(format!("unexpected JSON byte {other:?}")),
        }
    }

    fn expect(&mut self, token: &[u8]) -> Result<(), String> {
        if self.bytes.get(self.pos..self.pos + token.len()) == Some(token) {
            self.pos += token.len();
            Ok(())
        } else {
            Err(format!("expected {} at byte {}", String::from_utf8_lossy(token), self.pos))
        }
    }

    fn object(&mut self) -> Result<Json, String> {
        self.pos += 1;
        let mut out = BTreeMap::new();
        self.skip_ws();
        if self.bytes.get(self.pos) == Some(&b'}') {
            self.pos += 1;
            return Ok(Json::Object(out));
        }
        loop {
            self.skip_ws();
            let key = self.string()?;
            self.skip_ws();
            if self.bytes.get(self.pos) != Some(&b':') {
                return Err(format!("expected ':' at byte {}", self.pos));
            }
            self.pos += 1;
            let value = self.value()?;
            out.insert(key, value);
            self.skip_ws();
            match self.bytes.get(self.pos) {
                Some(b',') => self.pos += 1,
                Some(b'}') => {
                    self.pos += 1;
                    return Ok(Json::Object(out));
                }
                _ => return Err(format!("expected ',' or '}}' at byte {}", self.pos)),
            }
        }
    }

    fn array(&mut self) -> Result<Json, String> {
        self.pos += 1;
        let mut out = Vec::new();
        self.skip_ws();
        if self.bytes.get(self.pos) == Some(&b']') {
            self.pos += 1;
            return Ok(Json::Array(out));
        }
        loop {
            out.push(self.value()?);
            self.skip_ws();
            match self.bytes.get(self.pos) {
                Some(b',') => self.pos += 1,
                Some(b']') => {
                    self.pos += 1;
                    return Ok(Json::Array(out));
                }
                _ => return Err(format!("expected ',' or ']' at byte {}", self.pos)),
            }
        }
    }

    fn string(&mut self) -> Result<String, String> {
        if self.bytes.get(self.pos) != Some(&b'"') {
            return Err(format!("expected string at byte {}", self.pos));
        }
        self.pos += 1;
        let mut out = Vec::new();
        while let Some(&byte) = self.bytes.get(self.pos) {
            self.pos += 1;
            match byte {
                b'"' => return String::from_utf8(out).map_err(|e| e.to_string()),
                b'\\' => {
                    let escape = *self.bytes.get(self.pos).ok_or("bad JSON escape")?;
                    self.pos += 1;
                    match escape {
                        b'"' => out.push(b'"'),
                        b'\\' => out.push(b'\\'),
                        b'/' => out.push(b'/'),
                        b'b' => out.push(8),
                        b'f' => out.push(12),
                        b'n' => out.push(b'\n'),
                        b'r' => out.push(b'\r'),
                        b't' => out.push(b'\t'),
                        b'u' => {
                            let hex = self
                                .bytes
                                .get(self.pos..self.pos + 4)
                                .ok_or("bad JSON unicode escape")?;
                            let value = u16::from_str_radix(
                                std::str::from_utf8(hex).map_err(|e| e.to_string())?,
                                16,
                            )
                            .map_err(|e| e.to_string())?;
                            self.pos += 4;
                            let ch = char::from_u32(value as u32).unwrap_or('\u{fffd}');
                            let mut buffer = [0u8; 4];
                            out.extend_from_slice(ch.encode_utf8(&mut buffer).as_bytes());
                        }
                        other => return Err(format!("bad JSON escape \\{other}")),
                    }
                }
                other => out.push(other),
            }
        }
        Err("unterminated JSON string".to_owned())
    }

    fn number(&mut self) -> Result<Json, String> {
        let start = self.pos;
        while let Some(byte) = self.bytes.get(self.pos) {
            if byte.is_ascii_digit() || matches!(byte, b'-' | b'+' | b'.' | b'e' | b'E') {
                self.pos += 1;
            } else {
                break;
            }
        }
        let text = std::str::from_utf8(&self.bytes[start..self.pos]).map_err(|e| e.to_string())?;
        text.parse::<f64>()
            .map(Json::Number)
            .map_err(|e| format!("bad number at byte {start}: {e}"))
    }
}

fn json_string(value: &Json, keys: &[&str]) -> Option<String> {
    let Json::Object(map) = value else {
        return None;
    };
    for key in keys {
        if let Some(Json::String(text)) = map.get(*key) {
            return Some(text.clone());
        }
    }
    None
}

fn json_number(value: &Json, keys: &[&str]) -> Option<f32> {
    let Json::Object(map) = value else {
        return None;
    };
    for key in keys {
        if let Some(Json::Number(number)) = map.get(*key) {
            return Some(*number as f32);
        }
    }
    None
}

fn first_sound_path(value: &Json) -> Option<String> {
    match value {
        Json::String(text) => Some(text.clone()),
        Json::Array(items) => items.first().and_then(first_sound_path),
        Json::Object(_) => json_string(value, &["path", "file", "name", "sound"]),
        _ => None,
    }
}

fn sound_from_value(id: &str, value: &Json) -> Option<SoundDef> {
    let path = match value {
        Json::String(_) | Json::Array(_) => first_sound_path(value),
        Json::Object(map) => ["path", "file", "sound", "sounds", "name"]
            .iter()
            .find_map(|key| map.get(*key).and_then(first_sound_path)),
        _ => None,
    }?;
    Some(SoundDef {
        id: json_string(value, &["id"]).unwrap_or_else(|| id.to_owned()),
        path,
        volume: json_number(value, &["volume"]).unwrap_or(1.0),
        pitch: json_number(value, &["pitch"]).unwrap_or(1.0),
    })
}

/// Parse both common shapes:
/// `{"click": {"sounds": ["sound/click.wav"], "volume": 0.8}}` and
/// `[{"id": "click", "path": "sound/click.wav", "pitch": 1.2}]`.
pub fn parse_sound_defs(json: &str) -> Result<Vec<SoundDef>, String> {
    let root = JsonParser::new(json).parse()?;
    let mut defs = Vec::new();
    match root {
        Json::Object(map) => {
            for (id, value) in map {
                if let Some(def) = sound_from_value(&id, &value) {
                    defs.push(def);
                }
            }
        }
        Json::Array(items) => {
            for (index, value) in items.iter().enumerate() {
                let id = json_string(value, &["id", "name"])
                    .unwrap_or_else(|| format!("sound_{index}"));
                if let Some(def) = sound_from_value(&id, value) {
                    defs.push(def);
                }
            }
        }
        _ => return Err("sounds manifest must be an object or array".to_owned()),
    }
    Ok(defs)
}

// ---------------------------------------------------------------------------
// Global engine and Android bridge.
// ---------------------------------------------------------------------------

static ENGINE: OnceLock<Mutex<AudioEngine>> = OnceLock::new();

pub fn engine() -> &'static Mutex<AudioEngine> {
    ENGINE.get_or_init(|| {
        #[cfg(target_os = "android")]
        let backend: Box<dyn Backend> = Box::new(RaylibBackend);
        #[cfg(not(target_os = "android"))]
        let backend: Box<dyn Backend> = Box::new(NullBackend::default());
        Mutex::new(AudioEngine::new(backend))
    })
}

/// Called once from the renderer before the first sound is registered.
#[cfg(target_os = "android")]
pub fn init_for_android() {
    let mut engine = engine().lock().unwrap_or_else(|poisoned| poisoned.into_inner());
    engine.backend.init();
    for candidate in ["sounds.json", "assets/sounds.json"] {
        if let Some(bytes) = android_read_file(candidate) {
            if let Ok(text) = std::str::from_utf8(&bytes) {
                if let Ok(count) = engine.load_manifest(text) {
                    if count > 0 {
                        break;
                    }
                }
            }
        }
    }
}

#[cfg(target_os = "android")]
pub fn close_for_android() {
    let mut engine = engine().lock().unwrap_or_else(|poisoned| poisoned.into_inner());
    engine.backend.close();
}

#[cfg(target_os = "android")]
struct RaylibBackend;

#[cfg(target_os = "android")]
#[link(name = "raylib", kind = "static")]
extern "C" {
    fn megacraft_audio_init() -> c_int;
    fn megacraft_audio_load(index: c_int, path: *const c_char) -> c_int;
    fn megacraft_audio_play(index: c_int, volume: f32, pitch: f32, pan: f32);
    fn megacraft_audio_stop(index: c_int);
    fn megacraft_audio_close();
    fn megacraft_audio_read_file(path: *const c_char, out: *mut *mut u8, size: *mut c_int) -> c_int;
    fn megacraft_audio_free_file(data: *mut u8);
}

#[cfg(target_os = "android")]
fn android_read_file(path: &str) -> Option<Vec<u8>> {
    let path = CString::new(path).ok()?;
    let mut data: *mut u8 = ptr::null_mut();
    let mut size: c_int = 0;
    let ok = unsafe { megacraft_audio_read_file(path.as_ptr(), &mut data, &mut size) };
    if ok == 0 || data.is_null() || size <= 0 {
        return None;
    }
    let bytes = unsafe { std::slice::from_raw_parts(data, size as usize) }.to_vec();
    unsafe { megacraft_audio_free_file(data) };
    Some(bytes)
}

#[cfg(target_os = "android")]
impl Backend for RaylibBackend {
    fn init(&mut self) {
        unsafe { megacraft_audio_init() };
    }

    fn load(&mut self, index: u32, path: &str) -> bool {
        let Ok(path) = CString::new(path) else {
            return false;
        };
        unsafe { megacraft_audio_load(index as c_int, path.as_ptr()) != 0 }
    }

    fn play(&mut self, index: u32, volume: f32, pitch: f32, pan: f32) {
        unsafe { megacraft_audio_play(index as c_int, volume, pitch, pan) };
    }

    fn stop(&mut self, index: u32) {
        unsafe { megacraft_audio_stop(index as c_int) };
    }

    fn close(&mut self) {
        unsafe { megacraft_audio_close() };
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_object_and_array_manifests() {
        let object = r#"{
            "click": {"sounds": ["sound/click.wav"], "volume": 0.8, "pitch": 1.2},
            "step": {"path": "sound/step/stone1.wav"}
        }"#;
        let defs = parse_sound_defs(object).expect("object manifest");
        assert_eq!(defs.len(), 2);
        assert_eq!(defs[0].path, "sound/click.wav");
        assert_eq!(defs[0].volume, 0.8);
        assert_eq!(defs[0].pitch, 1.2);
        assert_eq!(defs[1].path, "sound/step/stone1.wav");

        let array = r#"[{"id":"harp","sounds":[{"name":"note/harp.ogg"}],"volume":0.5}]"#;
        let defs = parse_sound_defs(array).expect("array manifest");
        assert_eq!(defs[0].id, "harp");
        assert_eq!(defs[0].path, "note/harp.ogg");
        assert_eq!(defs[0].volume, 0.5);
    }

    #[test]
    fn spatial_math_matches_listener_expectations() {
        assert!((spatial_pan(0.0, 0.0, 0.0) - 0.5).abs() < 0.001);
        assert!(spatial_pan(4.0, 0.0, 0.0) > 0.6);
        assert!(spatial_pan(-4.0, 0.0, 0.0) < 0.4);
        assert!(spatial_pan(4.0, 0.0, std::f32::consts::PI) < 0.4);
        assert!((distance_attenuation(0.0, 16.0) - 1.0).abs() < 0.001);
        assert!((distance_attenuation(8.0, 16.0) - 0.5).abs() < 0.001);
        assert_eq!(distance_attenuation(20.0, 16.0), 0.0);
        assert_eq!(distance_attenuation(100.0, 0.0), 1.0);
    }

    #[test]
    fn engine_registers_manifest_and_applies_positional_gain() {
        let mut backend = NullBackend::default();
        backend.init();
        let mut engine = AudioEngine::new(Box::new(backend));
        let loaded = engine
            .load_manifest(r#"{"click":{"path":"sound/click.wav","volume":0.5}}"#)
            .expect("manifest");
        assert_eq!(loaded, 1);
        assert_eq!(engine.len(), 1);

        let mut options = PlayOptions::new();
        options.position = Some([8.0, 0.0, 0.0]);
        options.max_distance = 16.0;
        assert!(engine.play("click", &options));
        assert!(!engine.play("missing", &PlayOptions::new()));
        assert!(engine.play("sound/click.wav", &PlayOptions::new()));
        assert!(engine.stop("click"));

        let calls = engine.backend_calls();
        assert_eq!(calls.len(), 2);
        assert!((calls[0].volume - 0.25).abs() < 0.001); // 0.5 manifest * 0.5 distance
        assert!(calls[0].pan > 0.6);
        assert!((calls[1].volume - 1.0).abs() < 0.001);
        assert!((calls[1].pan - 0.5).abs() < 0.001);
    }
}
