import std;
import math;
import nn_init from "..";

fn main() {
    let x = nn_init::init_weights(4, 2, 0, 42);
    assert(x.ok && x.count == 8 && abs(x.bound - 1.0) < 1.0e-12);
    for i in 0..8 { assert(abs(x.weights[i]) <= x.bound + 1.0e-12); }

    let h = nn_init::init_weights(6, 4, 1, 42);
    assert(h.ok && abs(h.bound - 1.0) < 1.0e-12);

    let bad = nn_init::init_weights(0, 4, 0, 42);
    assert(!bad.ok && bad.rc == 1);
    assert(nn_init::init_diagnostic(bad.rc) == "invalid init mode (0=Xavier, 1=He) or fan dimensions");
    print("E2E OK");
}
