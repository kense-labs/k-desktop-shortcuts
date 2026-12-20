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
    print("E2E OK");
}
