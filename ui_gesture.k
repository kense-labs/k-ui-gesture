namespace ui_gesture;

import std;
import .internal.ui_gesture_core;

struct GestureConfig {
    drag_threshold: i64 = 12,
    long_press_ms:  i64 = 400,
}

struct GestureResult {
    ok:       bool = false,
    rc:       i64  = 0,
    kind:     i64  = 0,
    distance: i64  = 0,
}

inline fn gesture_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_gesture_input"; }
    return "unknown_error";
}

// kind: 1=tap, 2=long_press, 3=swipe_h, 4=swipe_v
inline fn recognize(spec: GestureConfig&, dx: i64, dy: i64, duration_ms: i64) -> GestureResult {
    if duration_ms < 0 || spec.drag_threshold <= 0 || spec.long_press_ms <= 0 {
        return GestureResult { ok: false, rc: 1, .. };
    }
    let dist = ui_gesture_core::manhattan(dx, dy);
    if dist >= spec.drag_threshold {
        let kind = if ui_gesture_core::abs_i64(dx) >= ui_gesture_core::abs_i64(dy) { 3 } else { 4 };
        return GestureResult { ok: true, rc: 0, kind: kind, distance: dist };
    }
    let kind = if duration_ms >= spec.long_press_ms { 2 } else { 1 };
    return GestureResult { ok: true, rc: 0, kind: kind, distance: dist };
}
