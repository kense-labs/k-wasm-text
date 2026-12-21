namespace wasm_text;

import std;
import .internal.wasm_text_core;

struct WatAst {
    ok:        bool = false,
    rc:        i64  = 0,
    forms:     i64  = 0,
    max_depth: i64  = 0,
}

inline fn text_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "WAT source must begin with (module"; }
    return "unbalanced S-expression parentheses in WAT";
}

inline fn parse_wat(src: const u8[:]) -> WatAst {
    if !wasm_text_core::starts_module(src) {
        return WatAst { ok: false, rc: 1, .. };
    }
    var depth:     i64 = 0;
    var max_depth: i64 = 0;
    var forms:     i64 = 0;
    for i in 0..src.len {
        let ch = src[i];
        if ch == 40 { // '('
            depth += 1;
            forms += 1;
            if depth > max_depth { max_depth = depth; }
        } else if ch == 41 { // ')'
            depth -= 1;
            if depth < 0 {
                return WatAst { ok: false, rc: 2, .. };
            }
        }
    }
    if depth != 0 || max_depth == 0 {
        return WatAst { ok: false, rc: 2, .. };
    }
    return WatAst { ok: true, rc: 0, forms: forms, max_depth: max_depth };
}
