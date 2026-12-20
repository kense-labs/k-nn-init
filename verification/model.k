import std;
import math;
import nn_init from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mode in 0..3 {
        for fi in 0..3 {
            for fo in 1..3 {
                let res = nn_init::init_weights(fi, fo, mode, 7);
                let expected = mode <= 1 && fi >= 1;
                var post = !expected && res.rc == 1;
                if expected {
                    var in_bnd = true;
                    for i in 0..res.count { if abs(res.weights[i]) > res.bound + 1.0e-12 { in_bnd = false; } }
                    post = res.rc == 0 && res.count == fi * fo && in_bnd && res.bound > 0.0;
                }
                law(idx, expected, res.ok, post);
                idx += 1;
            }
        }
    }
}
