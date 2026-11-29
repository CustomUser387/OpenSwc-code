//! Clean-room `.lang` loader and formatter.
//!
//! The original binary exposes `getGameLanguage`, `getGameLocale`,
//! `setGameUiLanguage`, `ui_language` and the locale codes `en_US`, `fr_FR`,
//! `pl_PL`, `es_ES`, `tr_TR`. This module implements the same key lookup and
//! `%s`/`%d`/`%1$s` formatting against small authored tables. Missing keys fall
//! back through `en_US` and finally to the key itself, matching Minecraft's
//! `I18n.format` behaviour.

#![allow(dead_code)] // renderer/screens consume the global API on Android

use std::collections::BTreeMap;
use std::sync::{Mutex, OnceLock};

const BUILTIN_LOCALES: [(&str, &str); 5] = [
    ("en_US", include_str!("../assets/lang/en_us.lang")),
    ("fr_FR", include_str!("../assets/lang/fr_fr.lang")),
    ("pl_PL", include_str!("../assets/lang/pl_pl.lang")),
    ("es_ES", include_str!("../assets/lang/es_es.lang")),
    ("tr_TR", include_str!("../assets/lang/tr_tr.lang")),
];

#[derive(Clone, Debug, Default)]
pub struct Lang {
    entries: BTreeMap<String, String>,
}

impl Lang {
    pub fn parse(text: &str) -> Self {
        let mut entries = BTreeMap::new();
        for line in text.split(['\n', '\r']) {
            let line = line.trim();
            if line.is_empty() || line.starts_with('#') || line.starts_with('!') {
                continue;
            }
            if let Some((key, value)) = line.split_once('=') {
                entries.insert(key.trim().to_owned(), rewrite_numeric(value.trim()));
            }
        }
        Self { entries }
    }

    pub fn get(&self, key: &str) -> Option<&str> {
        self.entries.get(key).map(String::as_str)
    }

    pub fn len(&self) -> usize {
        self.entries.len()
    }

    pub fn is_empty(&self) -> bool {
        self.entries.is_empty()
    }
}

/// `Locale.PATTERN` rewrites `%d`/`%f` to `%s` so Java format arguments can be
/// integers or floats. Keep explicit `%n$` indices intact.
fn rewrite_numeric(value: &str) -> String {
    let bytes = value.as_bytes();
    let mut out = String::with_capacity(value.len());
    let mut i = 0;
    let mut copied = 0;
    while i < bytes.len() {
        if bytes[i] != b'%' {
            i += 1;
            continue;
        }
        let mut j = i + 1;
        while bytes.get(j).is_some_and(u8::is_ascii_digit) {
            j += 1;
        }
        let index = if j > i + 1 && bytes.get(j) == Some(&b'$') {
            j += 1;
            Some((i + 1, j)) // digits plus '$'
        } else {
            j = i + 1;
            None
        };
        let value_start = index.map(|(_, end)| end).unwrap_or(j);
        let mut k = value_start;
        while bytes.get(k).is_some_and(|b| b.is_ascii_digit() || *b == b'.') {
            k += 1;
        }
        if !matches!(bytes.get(k), Some(b'd' | b'f')) {
            i += 1;
            continue;
        }
        out.push_str(&value[copied..i]);
        out.push('%');
        if let Some((start, end)) = index {
            out.push_str(&value[start..end]);
        }
        out.push('s');
        i = k + 1;
        copied = i;
    }
    out.push_str(&value[copied..]);
    out
}

/// Java-like `%s`/`%1$s` substitution for the conversions used by lang values.
pub fn format(pattern: &str, args: &[&str]) -> String {
    let bytes = pattern.as_bytes();
    let mut out = String::with_capacity(pattern.len());
    let mut i = 0;
    let mut copied = 0;
    let mut automatic = 0usize;
    while i < bytes.len() {
        if bytes[i] != b'%' {
            i += 1;
            continue;
        }
        out.push_str(&pattern[copied..i]);
        if bytes.get(i + 1) == Some(&b'%') {
            out.push('%');
            i += 2;
            copied = i;
            continue;
        }
        let mut j = i + 1;
        while bytes.get(j).is_some_and(u8::is_ascii_digit) {
            j += 1;
        }
        let index = if j > i + 1 && bytes.get(j) == Some(&b'$') {
            let parsed = pattern[i + 1..j].parse::<usize>().ok();
            j += 1;
            parsed
        } else {
            j = i + 1;
            None
        };
        match bytes.get(j) {
            Some(b's' | b'S' | b'd' | b'f') => {}
            _ => {
                out.push('%');
                i += 1;
                copied = i;
                continue;
            }
        }
        let selected = if let Some(one_based) = index {
            one_based.saturating_sub(1)
        } else {
            let current = automatic;
            automatic += 1;
            current
        };
        if let Some(arg) = args.get(selected) {
            out.push_str(arg);
        } else {
            out.push_str(&pattern[i..=j]);
        }
        i = j + 1;
        copied = i;
    }
    out.push_str(&pattern[copied..]);
    out
}

#[derive(Clone, Debug)]
pub struct Localization {
    locale: String,
    tables: BTreeMap<String, Lang>,
}

impl Default for Localization {
    fn default() -> Self {
        Self::new()
    }
}

impl Localization {
    pub fn new() -> Self {
        let tables = BUILTIN_LOCALES
            .iter()
            .map(|(code, text)| ((*code).to_owned(), Lang::parse(text)))
            .collect();
        Self { locale: "en_US".to_owned(), tables }
    }

    /// `setGameUiLanguage`: unknown codes fall back to `en_US`.
    pub fn set_locale(&mut self, code: &str) {
        let normalized = normalize_locale(code);
        self.locale = if self.tables.contains_key(&normalized) {
            normalized
        } else {
            "en_US".to_owned()
        };
    }

    pub fn locale(&self) -> &str {
        &self.locale
    }

    pub fn translate(&self, key: &str) -> String {
        self.tables
            .get(&self.locale)
            .and_then(|lang| lang.get(key))
            .or_else(|| self.tables.get("en_US").and_then(|lang| lang.get(key)))
            .unwrap_or(key)
            .to_owned()
    }

    pub fn format(&self, key: &str, args: &[&str]) -> String {
        format(&self.translate(key), args)
    }

    pub fn add(&mut self, locale: &str, key: &str, value: &str) {
        let code = normalize_locale(locale);
        let lang = self.tables.entry(code).or_default();
        lang.entries.insert(key.to_owned(), rewrite_numeric(value));
    }
}

pub fn normalize_locale(code: &str) -> String {
    let normalized = code.trim().replace('-', "_");
    let mut parts = normalized.split('_');
    let language = parts.next().unwrap_or("en").to_ascii_lowercase();
    let region = parts
        .next()
        .filter(|part| !part.is_empty())
        .unwrap_or("US")
        .to_ascii_uppercase();
    format!("{language}_{region}")
}

static ENGINE: OnceLock<Mutex<Localization>> = OnceLock::new();

pub fn engine() -> &'static Mutex<Localization> {
    ENGINE.get_or_init(|| Mutex::new(Localization::new()))
}

pub fn translate(key: &str) -> String {
    engine()
        .lock()
        .unwrap_or_else(|poisoned| poisoned.into_inner())
        .translate(key)
}

pub fn format_key(key: &str, args: &[&str]) -> String {
    engine()
        .lock()
        .unwrap_or_else(|poisoned| poisoned.into_inner())
        .format(key, args)
}

pub fn set_locale(code: &str) {
    engine()
        .lock()
        .unwrap_or_else(|poisoned| poisoned.into_inner())
        .set_locale(code);
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn parses_builtin_tables() {
        let lang = Localization::new();
        assert!(lang.tables["en_US"].len() > 30);
        assert_eq!(lang.translate("ui.cancel"), "Cancel");
        assert_eq!(lang.translate("missing.key"), "missing.key");
    }

    #[test]
    fn locale_falls_back_to_english() {
        let mut lang = Localization::new();
        lang.set_locale("pl-PL");
        assert_eq!(lang.locale(), "pl_PL");
        assert_eq!(lang.translate("ui.cancel"), "Anuluj");
        assert_eq!(lang.translate("chat.cannotSend"), "Cannot send chat message");
        lang.set_locale("de_DE");
        assert_eq!(lang.locale(), "en_US");
    }

    #[test]
    fn formats_positional_and_automatic_arguments() {
        let lang = Localization::new();
        assert_eq!(lang.format("chat.type.text", &["Steve", "hello"]), "<Steve> hello");
        assert_eq!(lang.format("ui.status", &["1.6.0", "7"]), "MegaCraft 0.4.2 - Lua API 1.6.0 - frame 7");
        assert_eq!(format("100%% %d %2$s", &["one", "two"]), "100% one two");
    }

    #[test]
    fn numeric_placeholders_are_rewritten() {
        let lang = Lang::parse("x=Filled %d blocks\ny=%2$d of %1$d");
        assert_eq!(lang.get("x"), Some("Filled %s blocks"));
        assert_eq!(lang.get("y"), Some("%2$s of %1$s"));
    }
}
