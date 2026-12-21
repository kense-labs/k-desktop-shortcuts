namespace desktop_shortcuts_core;

inline fn pack_chord(mods: i64, key_code: i64) -> i64 {
    return (mods << 10) + key_code;
}
