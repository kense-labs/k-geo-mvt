import std;
import geo_mvt from "..";

fn main() {
    // MoveTo(1): (1<<3)|1 = 9, dx=10 (zz=20), dy=-5 (zz=9)
    let cmds: const i64[3] = [9, 20, 9];
    let r = geo_mvt::read_tile(4096, 1, cmds[..]);
    assert(r.ok && r.vertex_count == 1 && r.last_x == 10 && r.last_y == -5);

    let bad = geo_mvt::read_tile(4096, 4, cmds[..]);
    assert(!bad.ok && bad.rc == 2);
    assert(geo_mvt::mvt_diagnostic(bad.rc) == "unsupported_mvt_geom_type");

    let poly: const i64[9] = [9, 0, 0, 18, 20, 0, 0, 20, 15];
    let rp = geo_mvt::read_tile(4096, 3, poly[..]);
    assert(rp.ok && rp.vertex_count == 3 && rp.last_x == 10 && rp.last_y == 10);

    let b1 = geo_mvt::read_tile(0, 1, cmds[..]);
    assert(!b1.ok && b1.rc == 1);
    let trunc_c: const i64[2] = [9, 20];
    let b3 = geo_mvt::read_tile(4096, 1, trunc_c[..]);
    assert(!b3.ok && b3.rc == 3);
    var empty_c: i64[>..] = [];
    let b4 = geo_mvt::read_tile(4096, 1, empty_c[..]);
    assert(!b4.ok && b4.rc == 4);
    assert(geo_mvt::mvt_diagnostic(0) == "ok");
    assert(geo_mvt::mvt_diagnostic(1) == "invalid_mvt_extent");
    assert(geo_mvt::mvt_diagnostic(3) == "unknown_or_truncated_command");
    assert(geo_mvt::mvt_diagnostic(4) == "empty_geometry_stream");
    print("E2E OK");
}
