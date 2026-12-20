import std;
import wasm_text from "..";

fn main() {
    let r = wasm_text::parse_wat("(module (func (export add)))");
    assert(r.ok && r.forms == 3 && r.max_depth == 3);

    let bad = wasm_text::parse_wat("(module (func)");
    assert(!bad.ok && bad.rc == 2);
    assert(wasm_text::text_diagnostic(bad.rc) == "unbalanced S-expression parentheses in WAT");

    let nonmod = wasm_text::parse_wat("(func)");
    assert(!nonmod.ok && nonmod.rc == 1);
    print("E2E OK");
}
