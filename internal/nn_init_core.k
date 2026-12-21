namespace nn_init_core;

import std;
import math;

inline fn lcg_sym(st: i64&) -> f64 {
    st = (st * 1103515245 + 12345) & 2147483647;
    return ((st * 1.0) / 2147483648.0) * 2.0 - 1.0;
}
