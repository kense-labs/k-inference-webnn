import std;
import math;
import inference_webnn from "..";

fn main() {
    let a = [-2.0, 0.5, 3.0];
    let b = [1.0, 2.0, 3.0];
    let cl = inference_webnn::compute(3, a[..], b[..]);
    assert(cl.ok && abs(cl.out[0] + 1.0) < 1.0e-12 && abs(cl.out[1] - 0.5) < 1.0e-12 && abs(cl.out[2] - 1.0) < 1.0e-12);

    let bad = inference_webnn::compute(9, a[..], b[..]);
    assert(!bad.ok && bad.rc == 1);
    assert(inference_webnn::webnn_diagnostic(bad.rc) == "unsupported WebNN operator");

    let b_short = [1.0];
    let b2 = inference_webnn::compute(0, a[..], b_short[..]);
    assert(!b2.ok && b2.rc == 2);
    assert(inference_webnn::webnn_diagnostic(0) == "ok");
    assert(inference_webnn::webnn_diagnostic(2) == "invalid or mismatched operand tensor lengths");
    print("E2E OK");
}
