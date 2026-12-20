import std;
import sql_oracle from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for proc_id in 0..5 {
        for out_mode in 1..5 {
            for flim in 0..3 {
                let pin = sql_oracle::BindParam { mode: 1, val: 4 };
                var pout = sql_oracle::BindParam { mode: out_mode, val: 99 };
                let exp = proc_id >= 1 && proc_id <= 3 && (out_mode == 2 || out_mode == 3) && flim >= 1;
                let r = sql_oracle::call_statement(proc_id, pin, pout, flim);
                let want = if proc_id == 1 { 8 } else if proc_id == 2 { 14 } else { 16 };
                let post = if exp {
                    r.rc == 0 && pout.val == want && r.out_val == want && r.fetched == flim
                } else {
                    r.rc > 0 && pout.val == 99 && r.fetched == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
