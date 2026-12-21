namespace editor_rules;

import std;
import .internal.editor_rules_core;

struct EditorRules {
    ok:           bool = false,
    rc:           i64  = 0,
    indent_size:  i64  = 4,
    use_spaces:   bool = true,
    eol_mode:     i64  = 0,
    max_line_len: i64  = 100,
}

inline fn rules_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_indent_or_eol"; }
    if rc == 2 { return "invalid_max_line_length"; }
    return "unknown_error";
}

inline fn load_rules(indent_size: i64, use_spaces: bool, eol_mode: i64, max_line_len: i64) -> EditorRules {
    if indent_size < 1 || indent_size > 8 || !editor_rules_core::valid_eol(eol_mode) {
        return EditorRules { ok: false, rc: 1, .. };
    }
    if max_line_len < 20 || max_line_len > 1000 {
        return EditorRules { ok: false, rc: 2, .. };
    }
    return EditorRules { ok: true, rc: 0, indent_size: indent_size, use_spaces: use_spaces, eol_mode: eol_mode, max_line_len: max_line_len };
}
