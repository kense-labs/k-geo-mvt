namespace geo_mvt_core;

import std;

inline fn zigzag_decode(u: i64) -> i64 {
    return if (u & 1) == 0 { u >> 1 } else { -((u + 1) >> 1) };
}

inline fn cmd_id(cmd_int: i64) -> i64 {
    return cmd_int & 7;
}

inline fn cmd_count(cmd_int: i64) -> i64 {
    return cmd_int >> 3;
}
