namespace sql_oracle_core;

import std;

// mode: 1=IN, 2=OUT, 3=INOUT
inline fn valid_bind_mode(mode: i64) -> bool {
    return mode >= 1 && mode <= 3;
}

inline fn exec_proc_math(proc_id: i64, in_val: i64) -> i64 {
    if proc_id == 1 { return in_val * 2; }
    if proc_id == 2 { return in_val + 10; }
    return in_val * in_val;
}
