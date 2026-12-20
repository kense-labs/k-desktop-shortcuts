namespace desktop_shortcuts_core;

fn pack_chord(mods: i64, key_code: i64) -> i64 {
    return mods * 1024 + key_code;
}
