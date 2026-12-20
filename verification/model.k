import std;
import editor_rules from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for ind_i in 0..3 {
        for eol in 0..3 {
            for ml_i in 0..4 {
                let ind = if ind_i == 0 { 0 } else if ind_i == 1 { 4 } else { 10 };
                let ml = if ml_i == 0 { 10 } else if ml_i == 1 { 80 } else if ml_i == 2 { 120 } else { 2000 };
                let exp = ind >= 1 && ind <= 8 && (eol == 0 || eol == 1) && ml >= 20 && ml <= 1000;
                let r = editor_rules::load_rules(ind, true, eol, ml);
                let post = if exp {
                    r.rc == 0 && r.indent_size == ind && r.eol_mode == eol && r.max_line_len == ml
                } else {
                    r.rc > 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
