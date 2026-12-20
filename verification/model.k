import std;
import wasm_text from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let samples = [
        "(module)",
        "(module (func))",
        "(module (memory 1) (export m))",
        "(module (func (param i32)))",
        "",
        "(func)",
        "(module",
        "(module (func)",
        "(module ))",
        "(mod)",
    ];
    let exps = [true, true, true, true, false, false, false, false, false, false];
    let want_forms = [1, 2, 3, 3, 0, 0, 0, 0, 0, 0];
    for rep in 0..2 {
        for i in 0..10 {
            let r = wasm_text::parse_wat(samples[i]);
            let exp = exps[i];
            let post = if exp { r.rc == 0 && r.forms == want_forms[i] && r.max_depth >= 1 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
