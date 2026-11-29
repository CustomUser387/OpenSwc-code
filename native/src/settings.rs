//! Backing store for `g.storage.*` and `g.settings.*`.
//!
//! Values are kept as the shared JSON tree so nested plugin configs survive
//! round trips exactly as their Lua tables did. On Android the store is also
//! flushed to the app's private files directory; host tests stay in memory
//! unless a path is configured explicitly.

#![allow(dead_code)] // file-backed helpers are consumed by the Android renderer

use std::collections::BTreeMap;
use std::fs;
use std::path::{Path, PathBuf};
use std::sync::{Mutex, OnceLock};

use crate::json::Json;

static STORE: OnceLock<Mutex<BTreeMap<String, Json>>> = OnceLock::new();
static PATH: OnceLock<Mutex<Option<PathBuf>>> = OnceLock::new();

fn store() -> &'static Mutex<BTreeMap<String, Json>> {
    STORE.get_or_init(|| Mutex::new(BTreeMap::new()))
}

fn path() -> &'static Mutex<Option<PathBuf>> {
    PATH.get_or_init(|| Mutex::new(None))
}

/// Private app storage on Android; opt-in via `MEGACRAFT_SETTINGS` on the host.
pub fn default_path() -> Option<PathBuf> {
    #[cfg(target_os = "android")]
    {
        Some(PathBuf::from("/data/data/com.lituty.megacraftpe/files/megacraft_settings.json"))
    }
    #[cfg(not(target_os = "android"))]
    {
        std::env::var_os("MEGACRAFT_SETTINGS").map(PathBuf::from)
    }
}

/// Configure the file used by [`load`] and [`flush`]. `None` keeps the store
/// purely in memory, which is the default for unit tests.
pub fn set_storage_path(value: Option<PathBuf>) {
    *path().lock().unwrap_or_else(|e| e.into_inner()) = value;
}

pub fn configure_default() {
    set_storage_path(default_path());
}

fn read_file(path: &Path) -> Result<BTreeMap<String, Json>, String> {
    let text = fs::read_to_string(path).map_err(|error| format!("{}: {error}", path.display()))?;
    match crate::json::parse(&text)? {
        Json::Object(map) => Ok(map),
        _ => Err(format!("{}: expected a JSON object", path.display())),
    }
}

fn write_file(path: &Path, values: &BTreeMap<String, Json>) -> Result<(), String> {
    if let Some(parent) = path.parent() {
        if !parent.as_os_str().is_empty() {
            fs::create_dir_all(parent)
                .map_err(|error| format!("{}: {error}", parent.display()))?;
        }
    }
    let text = Json::Object(values.clone()).to_json_string();
    fs::write(path, text).map_err(|error| format!("{}: {error}", path.display()))
}

/// Reload the in-memory store from the configured file. Missing files are a
/// normal first-run condition and leave the current values untouched.
pub fn load() -> Result<(), String> {
    let configured = path().lock().unwrap_or_else(|e| e.into_inner()).clone();
    match configured {
        Some(path) if path.exists() => {
            let values = read_file(&path)?;
            *store().lock().unwrap_or_else(|e| e.into_inner()) = values;
            Ok(())
        }
        _ => Ok(()),
    }
}

/// Persist the current store to the configured file.
pub fn flush() -> Result<(), String> {
    let configured = path().lock().unwrap_or_else(|e| e.into_inner()).clone();
    match configured {
        Some(path) => {
            let values = store().lock().unwrap_or_else(|e| e.into_inner()).clone();
            write_file(&path, &values)
        }
        None => Ok(()),
    }
}

/// Explicit save/load helpers used by host tests and by save migration.
pub fn save_to(path: &Path) -> Result<(), String> {
    let values = store().lock().unwrap_or_else(|e| e.into_inner()).clone();
    write_file(path, &values)
}

pub fn load_from(path: &Path) -> Result<(), String> {
    let values = read_file(path)?;
    *store().lock().unwrap_or_else(|e| e.into_inner()) = values;
    Ok(())
}

pub fn get(key: &str) -> Option<Json> {
    store().lock().unwrap_or_else(|e| e.into_inner()).get(key).cloned()
}

pub fn set(key: &str, value: Json) {
    store()
        .lock()
        .unwrap_or_else(|e| e.into_inner())
        .insert(key.to_owned(), value);
    // Best effort: mod configs keep working even when app storage is full.
    let _ = flush();
}

pub fn setting_id(id: &str) -> String {
    format!("settings.{id}")
}

pub fn clear() {
    store().lock().unwrap_or_else(|e| e.into_inner()).clear();
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn stores_nested_json() {
        let key = format!("plugin.config.{}", std::process::id());
        let value = Json::Object(BTreeMap::from([
            ("enabled".to_owned(), Json::Bool(true)),
            ("values".to_owned(), Json::Array(vec![Json::Number(1.0), Json::Number(2.0)])),
        ]));
        set(&key, value.clone());
        assert_eq!(get(&key), Some(value));
    }

    #[test]
    fn settings_survive_a_disk_round_trip() {
        static COUNTER: std::sync::atomic::AtomicU32 = std::sync::atomic::AtomicU32::new(0);
        let unique = COUNTER.fetch_add(1, std::sync::atomic::Ordering::Relaxed);
        let path = std::env::temp_dir().join(format!(
            "megacraft-settings-{}-{unique}.json",
            std::process::id()
        ));
        let key = format!("disk.roundtrip.{unique}");
        set(&key, Json::String("first".to_owned()));
        save_to(&path).expect("settings file written");
        set(&key, Json::String("changed".to_owned()));
        load_from(&path).expect("settings file read");
        assert_eq!(get(&key), Some(Json::String("first".to_owned())));
        let _ = fs::remove_file(&path);
    }
}
