namespace geo_mvt;

import std;
import .internal.geo_mvt_core;

struct MvtTile {
    ok:           bool = false,
    rc:           i64  = 0,
    extent:       i64  = 4096,
    geom_type:    i64  = 0,
    vertex_count: i64  = 0,
    last_x:       i64  = 0,
    last_y:       i64  = 0,
}

inline fn mvt_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_mvt_extent"; }
    if rc == 2 { return "unsupported_mvt_geom_type"; }
    if rc == 3 { return "unknown_or_truncated_command"; }
    return "empty_geometry_stream";
}

inline fn read_tile(extent: i64, geom_type: i64, cmds: const i64[:]) -> MvtTile {
    if extent <= 0 || extent > 65536 {
        return MvtTile { ok: false, rc: 1, .. };
    }
    if geom_type < 1 || geom_type > 3 {
        return MvtTile { ok: false, rc: 2, .. };
    }
    var i:     i64 = 0;
    var cx:    i64 = 0;
    var cy:    i64 = 0;
    var verts: i64 = 0;
    while i >= 0 && i < cmds.len {
        let ci = cmds[i];
        i += 1;
        let id = geo_mvt_core::cmd_id(ci);
        let cnt = geo_mvt_core::cmd_count(ci);
        if id == 1 || id == 2 {
            if cnt <= 0 || i + cnt * 2 > cmds.len {
                return MvtTile { ok: false, rc: 3, .. };
            }
            for k in 0..cnt {
                let i1 = i + 1;
                let vx = if i >= 0 && i < cmds.len { cmds[i] } else { 0 };
                let vy = if i1 >= 0 && i1 < cmds.len { cmds[i1] } else { 0 };
                cx += geo_mvt_core::zigzag_decode(vx);
                cy += geo_mvt_core::zigzag_decode(vy);
                i += 2;
                verts += 1;
            }
        } else if id == 7 {
            if cnt != 1 { return MvtTile { ok: false, rc: 3, .. }; }
        } else {
            return MvtTile { ok: false, rc: 3, .. };
        }
    }
    if verts == 0 {
        return MvtTile { ok: false, rc: 4, .. };
    }
    return MvtTile { ok: true, rc: 0, extent: extent, geom_type: geom_type, vertex_count: verts, last_x: cx, last_y: cy };
}
