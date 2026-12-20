import std;
import binaryfmt_archive from "..";

fn main() {
    // ar magic (8B) + member1(sz=3 + 1 pad = 7B) = 15B
    let ar: u8[15] = [33, 60, 97, 114, 99, 104, 62, 10, 3, 96, 10, 1, 2, 3, 10];
    let r = binaryfmt_archive::list_members(ar[..]);
    assert(r.ok && r.members == 1 && r.payload_bytes == 3);

    let bad: u8[14] = [33, 60, 97, 114, 99, 104, 62, 10, 3, 96, 10, 1, 2, 3]; // missing odd-size pad byte
    let br = binaryfmt_archive::list_members(bad[..]);
    assert(!br.ok && br.rc == 2);
    assert(binaryfmt_archive::archive_diagnostic(br.rc) == "truncated or invalid ar member entry");
    print("E2E OK");
}
