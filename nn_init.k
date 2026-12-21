namespace nn_init;

import std;
import math;
import .internal.nn_init_core;

struct InitTensor {
    ok:      bool    = false,
    rc:      i64     = 0,
    count:   i64     = 0,
    bound:   f64     = 0.0,
    weights: f64[64] = [0.0; 64],
}

inline fn init_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid init mode (0=Xavier, 1=He) or fan dimensions";
}

// mode: 0=Xavier Uniform [-sqrt(6/(in+out)), +], 1=He Uniform [-sqrt(6/in), +]
inline fn init_weights(fan_in: i64, fan_out: i64, mode: i64, seed: i64) -> InitTensor {
    if mode < 0 || mode > 1 || fan_in < 1 || fan_out < 1 || fan_in * fan_out > 64 {
        return InitTensor { ok: false, rc: 1, .. };
    }
    let bnd = if mode == 0 {
        sqrt(6.0 / ((fan_in + fan_out) * 1.0))
    } else {
        sqrt(6.0 / (fan_in * 1.0))
    };
    var st = if seed <= 0 { 1 } else { seed & 2147483647 };
    let n = fan_in * fan_out;
    var out = InitTensor { ok: true, rc: 0, count: n, bound: bnd, .. };
    for i in 0..n {
        out.weights[i] = nn_init_core::lcg_sym(st) * bnd;
    }
    return out;
}
