//! Local chat log and the `chat_send` event gate.
//!
//! `g.chat.print` appends a line that the renderer/HUD can display.
//! `g.chat.send` first dispatches `chat_send` through the Lua event bus so
//! registered commands can consume the message; the line is only echoed when
//! no listener cancelled the default action.

use std::sync::Mutex;
use std::sync::OnceLock;

use crate::events::{self, Field};

static LOG: OnceLock<Mutex<Vec<String>>> = OnceLock::new();

fn log() -> &'static Mutex<Vec<String>> {
    LOG.get_or_init(|| Mutex::new(Vec::new()))
}

pub fn print(text: &str) {
    let mut lines = log().lock().unwrap_or_else(|e| e.into_inner());
    lines.push(text.to_owned());
    if lines.len() > 256 {
        lines.remove(0);
    }
}

/// Send a chat line, returning `false` when a Lua listener consumed it.
pub fn send(text: &str) -> bool {
    let allowed = events::emit(
        "chat_send",
        &[("text", Field::from(text)), ("cancellable", Field::Bool(true))],
    );
    if allowed && !crate::network::send_chat(text) {
        print(text);
    }
    allowed
}

pub fn lines() -> Vec<String> {
    log().lock().unwrap_or_else(|e| e.into_inner()).clone()
}

pub fn clear() {
    log().lock().unwrap_or_else(|e| e.into_inner()).clear();
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::lua_vm::LuaVm;

    #[test]
    fn commands_can_consume_chat() {
        let _guard = crate::network::NETWORK_TEST_LOCK.lock().unwrap_or_else(|e| e.into_inner());
        let vm = LuaVm::new().expect("Lua state");
        clear();
        vm.exec(
            r#"
            game.events.on("chat_send", function(raw)
                handled = raw.text
                if raw.text == "/consume" then consumed = raw.text end
                return raw.text ~= "/consume"
            end)
            "#,
        )
        .unwrap();
        assert_eq!(send("/consume"), false);
        assert_eq!(send("hello"), true);
        assert_eq!(lines(), vec!["hello".to_owned()]);
        vm.exec("assert(consumed == '/consume' and handled == 'hello')").unwrap();
    }
}
