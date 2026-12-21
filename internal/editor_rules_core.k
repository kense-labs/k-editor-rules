namespace editor_rules_core;

inline fn valid_eol(eol: i64) -> bool {
    return eol == 0 || eol == 1; // 0=LF, 1=CRLF
}
