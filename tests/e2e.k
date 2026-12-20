import std;
import editor_rules from "..";

fn main() {
    let r = editor_rules::load_rules(4, true, 0, 120);
    assert(r.ok && r.indent_size == 4 && r.use_spaces && r.max_line_len == 120);

    let bad = editor_rules::load_rules(4, true, 0, 10);
    assert(!bad.ok && bad.rc == 2);
    assert(editor_rules::rules_diagnostic(bad.rc) == "invalid_max_line_length");

    let eol = editor_rules::load_rules(2, false, 3, 80);
    assert(!eol.ok && eol.rc == 1);
    print("E2E OK");
}
