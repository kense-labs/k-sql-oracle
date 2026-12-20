import std;
import sql_oracle from "..";

fn main() {
    let pin = sql_oracle::BindParam { mode: 1, val: 6 };
    var pout = sql_oracle::BindParam { mode: 2, val: 0 };
    let r = sql_oracle::call_statement(3, pin, pout, 10);
    assert(r.ok && r.rc == 0 && pout.val == 36 && r.fetched == 5);

    var pbad = sql_oracle::BindParam { mode: 1, val: 9 };
    let e = sql_oracle::call_statement(1, pin, pbad, 10);
    assert(!e.ok && e.rc == 2 && pbad.val == 9);
    assert(sql_oracle::oracle_diagnostic(e.rc) == "ORA-01008 invalid bind mode");

    var pout2 = sql_oracle::BindParam { mode: 3, val: 0 };
    let r2 = sql_oracle::call_statement(2, pin, pout2, 2);
    assert(r2.ok && pout2.val == 16 && r2.fetched == 2 && pout.val == 36);
    // diagnostic coverage
    assert(sql_oracle::oracle_diagnostic(0) == "ok");
    assert(sql_oracle::oracle_diagnostic(1) == "ORA-06550 unknown procedure");
    assert(sql_oracle::oracle_diagnostic(2) == "ORA-01008 invalid bind mode");
    assert(sql_oracle::oracle_diagnostic(99) == "ORA-01000 invalid fetch limit");
    assert(sql_oracle::oracle_diagnostic(-1) == "ORA-01000 invalid fetch limit");
    // edge coverage
    let e_proc = sql_oracle::call_statement(9, pin, pout, 10);
    assert(!e_proc.ok && e_proc.rc == 1);
    let e_lim = sql_oracle::call_statement(1, pin, pout, 0);
    assert(!e_lim.ok && e_lim.rc == 3);
    print("E2E OK");
}
