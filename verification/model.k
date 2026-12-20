import std;
import desktop_shortcuts from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for init_n in 0..3 {
        for mods in 0..3 {
            for kc_i in 0..4 {
                let kc = if kc_i == 0 { 0 } else if kc_i == 1 { 65 } else if kc_i == 2 { 66 } else { 300 };
                var t = desktop_shortcuts::ShortcutTable { count: 0, max_keys: 2, .. };
                if init_n >= 1 { let _ = desktop_shortcuts::register_key(t, 1, 65); }
                if init_n >= 2 { let _ = desktop_shortcuts::register_key(t, 2, 66); }
                let before = t.count;
                let valid = mods >= 1 && mods <= 15 && kc >= 1 && kc <= 255;
                let dup = (before >= 1 && mods == 1 && kc == 65) || (before >= 2 && mods == 2 && kc == 66);
                let exp = valid && !dup && before < 2;
                let r = desktop_shortcuts::register_key(t, mods, kc);
                let post = if exp {
                    r.rc == 0 && r.slot == before && t.count == before + 1
                } else {
                    r.rc > 0 && t.count == before
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
