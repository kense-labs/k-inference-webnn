namespace inference_webnn;

import std;
import .internal.inference_webnn_core;

struct WebnnOut {
    ok:  bool    = false,
    rc:  i64     = 0,
    len: i64     = 0,
    out: f64[16] = [0.0; 16],
}

inline fn webnn_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported WebNN operator"; }
    return "invalid or mismatched operand tensor lengths";
}

// op: 0=add, 1=mul, 2=relu(a), 3=clamp(a, -1, 1)
inline fn compute(op: i64, a: const f64[:], b: const f64[:]) -> WebnnOut {
    if op < 0 || op > 3 {
        return WebnnOut { ok: false, rc: 1, .. };
    }
    let n = a.len;
    if n < 1 || n > 16 || ((op == 0 || op == 1) && b.len != n) {
        return WebnnOut { ok: false, rc: 2, .. };
    }
    var out = WebnnOut { ok: true, rc: 0, len: n, .. };
    for i in 0..n {
        let bv = if op <= 1 { b[i] } else { 0.0 };
        out.out[i] = inference_webnn_core::webnn_elem(op, a[i], bv);
    }
    return out;
}
