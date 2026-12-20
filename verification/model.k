import std;
import math;
import inference_webnn from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let a = [-2.0, 2.0];
    let b = [3.0, 4.0];
    let b_short = [3.0];
    for op in 0..5 {
        for b_ok in 0..2 {
            let res = if b_ok == 1 { inference_webnn::compute(op, a[..], b[..]) } else { inference_webnn::compute(op, a[..], b_short[..]) };
            let expected = op <= 3 && (op >= 2 || b_ok == 1);
            let post = if expected {
                res.rc == 0 && res.len == 2 && (op != 3 || (abs(res.out[0] + 1.0) < 1.0e-12 && abs(res.out[1] - 1.0) < 1.0e-12))
            } else {
                res.rc > 0
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
