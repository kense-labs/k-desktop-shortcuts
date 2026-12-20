import std;
import desktop_shortcuts from "..";

fn main() {
    var t = desktop_shortcuts::ShortcutTable { count: 0, max_keys: 2, .. };
    let r = desktop_shortcuts::register_key(t, 1, 75);
    assert(r.ok && r.slot == 0 && t.count == 1);

    let dup = desktop_shortcuts::register_key(t, 1, 75);
    assert(!dup.ok && dup.rc == 2 && t.count == 1);
    assert(desktop_shortcuts::shortcuts_diagnostic(dup.rc) == "shortcut_already_registered");

    let nomod = desktop_shortcuts::register_key(t, 0, 75);
    assert(!nomod.ok && nomod.rc == 1);
    assert(desktop_shortcuts::shortcuts_diagnostic(0) == "ok");
    assert(desktop_shortcuts::shortcuts_diagnostic(1) == "modifier_required_or_invalid_key");
    assert(desktop_shortcuts::shortcuts_diagnostic(2) == "shortcut_already_registered");
    assert(desktop_shortcuts::shortcuts_diagnostic(3) == "shortcut_table_full");
    assert(desktop_shortcuts::shortcuts_diagnostic(99) == "unknown_error");
    var cov_sp_1 = desktop_shortcuts::ShortcutTable { count: 0, max_keys: 2, .. };
    let cov_r_1 = desktop_shortcuts::register_key(cov_sp_1, 1, 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    var cov_sf = desktop_shortcuts::ShortcutTable { count: 0, max_keys: 1, .. };
    let cov_ok1 = desktop_shortcuts::register_key(cov_sf, 1, 65);
    assert(cov_ok1.ok);
    let cov_full = desktop_shortcuts::register_key(cov_sf, 1, 66);
    assert(!cov_full.ok && cov_full.rc == 3);
    print("E2E OK");
}
