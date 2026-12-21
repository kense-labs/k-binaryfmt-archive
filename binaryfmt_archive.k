namespace binaryfmt_archive;

import std;
import .internal.binaryfmt_archive_core;

struct ArchiveInfo {
    ok:            bool = false,
    rc:            i64  = 0,
    members:       i64  = 0,
    payload_bytes: i64  = 0,
}

inline fn archive_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid Unix ar archive magic"; }
    return "truncated or invalid ar member entry";
}

// Compact ar after 8-byte magic: each member [size_u8, 0x60, 0x0a, payload(size), optional 1-byte pad if odd]
inline fn list_members(b: const u8[:]) -> ArchiveInfo {
    if !binaryfmt_archive_core::has_ar_magic(b) {
        return ArchiveInfo { ok: false, rc: 1, .. };
    }
    var pos: i64 = 8;
    var cnt: i64 = 0;
    var tot: i64 = 0;
    while pos >= 0 && pos < b.len {
        let p1 = pos + 1;
        let p2 = pos + 2;
        if p2 >= b.len || b[p1] != 96 || b[p2] != 10 {
            return ArchiveInfo { ok: false, rc: 2, .. };
        }
        let sz: i64 = b[pos];
        let padded = sz + (sz % 2);
        if 3 + padded > b.len - pos {
            return ArchiveInfo { ok: false, rc: 2, .. };
        }
        pos += 3 + padded;
        cnt += 1;
        tot += sz;
    }
    return ArchiveInfo { ok: true, rc: 0, members: cnt, payload_bytes: tot };
}
