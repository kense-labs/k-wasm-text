namespace wasm_text_core;

import std;

inline fn starts_module(s: const u8[:]) -> bool {
    return s.len >= 7 && s[0..7] == "(module";
}
