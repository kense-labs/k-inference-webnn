namespace inference_webnn_core;

import std;

inline fn webnn_elem(op: i64, a: f64, b: f64) -> f64 {
    if op == 0 { return a + b; }
    if op == 1 { return a * b; }
    if op == 2 { return if a > 0.0 { a } else { 0.0 }; }
    return if a < -1.0 { -1.0 } else if a > 1.0 { 1.0 } else { a };
}
