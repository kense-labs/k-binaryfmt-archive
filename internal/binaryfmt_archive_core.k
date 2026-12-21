namespace binaryfmt_archive_core;

import std;

inline fn has_ar_magic(b: const u8[:]) -> bool {
    return b.len >= 8 && b[0..7] == "!<arch>" && b[7] == 10;
}
