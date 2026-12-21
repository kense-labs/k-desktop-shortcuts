namespace desktop_shortcuts;

import std;
import .internal.desktop_shortcuts_core;

struct ShortcutTable {
    count:    i64    = 0,
    max_keys: i64    = 4,
    chords:   i64[8] = [0; 8],
}

struct RegResult {
    ok:    bool = false,
    rc:    i64  = 0,
    slot:  i64  = -1,
    chord: i64  = 0,
}

inline fn shortcuts_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "modifier_required_or_invalid_key"; }
    if rc == 2 { return "shortcut_already_registered"; }
    if rc == 3 { return "shortcut_table_full"; }
    return "unknown_error";
}

inline fn register_key(tbl: ShortcutTable&, mods: i64, key_code: i64) -> RegResult {
    if mods <= 0 || mods > 15 {
        return RegResult { ok: false, rc: 1, .. };
    }
    if key_code <= 0 || key_code > 255 {
        return RegResult { ok: false, rc: 1, .. };
    }
    let ch = desktop_shortcuts_core::pack_chord(mods, key_code);
    let cnt = tbl.count;
    for i in 0..cnt {
        if tbl.chords[i & 7] == ch {
            return RegResult { ok: false, rc: 2, slot: i, chord: ch };
        }
    }
    if tbl.count >= tbl.max_keys {
        return RegResult { ok: false, rc: 3, .. };
    }
    let slot = tbl.count;
    tbl.chords[slot & 7] = ch;
    tbl.count += 1;
    return RegResult { ok: true, rc: 0, slot: slot, chord: ch };
}
