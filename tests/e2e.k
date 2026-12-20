import std;
import ui_gesture from "..";

fn main() {
    var cfg = ui_gesture::GestureConfig { drag_threshold: 10, long_press_ms: 500 };
    let r = ui_gesture::recognize(cfg, 24, 4, 120);
    assert(r.ok && r.kind == 3 && r.distance == 28);

    let e = ui_gesture::recognize(cfg, 0, 0, -5);
    assert(!e.ok && e.rc == 1);
    assert(ui_gesture::gesture_diagnostic(e.rc) == "invalid_gesture_input");

    let lp = ui_gesture::recognize(cfg, 2, 1, 600);
    assert(lp.ok && lp.kind == 2);
    assert(ui_gesture::gesture_diagnostic(0) == "ok");
    assert(ui_gesture::gesture_diagnostic(1) == "invalid_gesture_input");
    assert(ui_gesture::gesture_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
