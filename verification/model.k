import std;
import ui_gesture from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn abs_v(v: i64) -> i64 { return if v < 0 { -v } else { v }; }

fn main() {
    var idx: i64 = 0;
    var cfg = ui_gesture::GestureConfig { drag_threshold: 10, long_press_ms: 400 };
    for dx_i in 0..4 {
        for dy_i in 0..3 {
            for dur_i in 0..4 {
                let dx = if dx_i == 0 { 0 } else if dx_i == 1 { 4 } else if dx_i == 2 { 14 } else { -18 };
                let dy = if dy_i == 0 { 0 } else if dy_i == 1 { 5 } else { 20 };
                let dur = if dur_i == 0 { -10 } else if dur_i == 1 { 50 } else if dur_i == 2 { 400 } else { 800 };
                let exp = dur >= 0;
                let r = ui_gesture::recognize(cfg, dx, dy, dur);
                let dist = abs_v(dx) + abs_v(dy);
                let exp_kind = if dist >= 10 {
                    if abs_v(dx) >= abs_v(dy) { 3 } else { 4 }
                } else if dur >= 400 { 2 } else { 1 };
                let post = if exp {
                    r.rc == 0 && r.kind == exp_kind && r.distance == dist
                } else {
                    r.rc == 1 && r.kind == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
