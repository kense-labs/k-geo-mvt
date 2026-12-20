import std;
import geo_mvt from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let exts:       const i64[2] = [0, 4096];
    let gts:        const i64[5] = [0, 1, 2, 3, 4];
    let good_cmds:  const i64[3] = [9, 6, 3]; // dx=3, dy=-2
    let trunc_cmds: const i64[2] = [9, 6];
    for ei in 0..2 {
        for gi in 0..5 {
            let exp = exts[ei] > 0 && gts[gi] >= 1 && gts[gi] <= 3;
            let r = geo_mvt::read_tile(exts[ei], gts[gi], good_cmds[..]);
            let post = if exp { r.rc == 0 && r.last_x == 3 && r.last_y == -2 } else { r.rc > 0 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
    let rt = geo_mvt::read_tile(4096, 1, trunc_cmds[..]);
    law(idx, false, rt.ok, rt.rc == 3);
    idx += 1;
    let empty_cmds: const i64[0] = [];
    let re = geo_mvt::read_tile(4096, 1, empty_cmds[..]);
    law(idx, false, re.ok, re.rc == 4);
}
