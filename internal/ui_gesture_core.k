namespace ui_gesture_core;

inline fn abs_i64(v: i64) -> i64 {
    return if v < 0 { -v } else { v };
}

inline fn manhattan(dx: i64, dy: i64) -> i64 {
    return abs_i64(dx) + abs_i64(dy);
}
