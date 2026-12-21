namespace sql_oracle;

import std;
import .internal.sql_oracle_core;

struct BindParam {
    mode: i64 = 1,
    val:  i64 = 0,
}

struct CallOutcome {
    ok:      bool = false,
    rc:      i64  = 0,
    out_val: i64  = 0,
    fetched: i64  = 0,
}

inline fn oracle_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "ORA-06550 unknown procedure"; }
    if rc == 2 { return "ORA-01008 invalid bind mode"; }
    return "ORA-01000 invalid fetch limit";
}

inline fn call_statement(proc_id: i64, p_in: BindParam, p_out: BindParam&, fetch_limit: i64) -> CallOutcome {
    if proc_id < 1 || proc_id > 3 {
        return CallOutcome { ok: false, rc: 1, out_val: p_out.val, fetched: 0 };
    }
    if !sql_oracle_core::valid_bind_mode(p_in.mode) || !sql_oracle_core::valid_bind_mode(p_out.mode) || p_out.mode == 1 {
        return CallOutcome { ok: false, rc: 2, out_val: p_out.val, fetched: 0 };
    }
    if fetch_limit <= 0 || fetch_limit > 100 {
        return CallOutcome { ok: false, rc: 3, out_val: p_out.val, fetched: 0 };
    }
    let res = sql_oracle_core::exec_proc_math(proc_id, p_in.val);
    p_out.val = res;
    let fetched = if fetch_limit < 5 { fetch_limit } else { 5 };
    return CallOutcome { ok: true, rc: 0, out_val: res, fetched: fetched };
}
