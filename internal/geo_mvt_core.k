namespace geo_mvt_core;

import std;

fn zigzag_decode(u: i64) -> i64 {
    if (u & 1) == 0 { return u / 2; }
    return -((u + 1) / 2);
}

fn cmd_id(cmd_int: i64) -> i64 {
    return cmd_int & 7;
}

fn cmd_count(cmd_int: i64) -> i64 {
    return cmd_int >> 3;
}
