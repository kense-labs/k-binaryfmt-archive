import std;
import binaryfmt_archive from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let szs: u8[5] = [2, 3, 4, 5, 6];
    for mag in 0..2 {
        for trl in 0..2 {
            for si in 0..5 {
                let m0: u8 = if mag == 1 { 33 } else { 0 };
                let t1: u8 = if trl == 1 { 96 } else { 0 };
                let sz = szs[si];
                let buf: u8[15] = [m0, 60, 97, 114, 99, 104, 62, 10, sz, t1, 10, 1, 2, 3, 10];
                let sv:  i64    = sz;
                let pad_sz = sv + (sv % 2);
                let exp = mag == 1 && trl == 1 && 3 + pad_sz == 7;
                let r = binaryfmt_archive::list_members(buf[..]);
                let post = if exp { r.rc == 0 && r.members == 1 && r.payload_bytes == sv } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
