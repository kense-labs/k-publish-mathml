namespace publish_mathml_core;

import std;

inline fn find_m(hay: const u8[:], start: i64, needle: const u8[:]) -> i64 {
    if needle.len == 0 || start + needle.len > hay.len { return -1; }
    for i in start..(hay.len - needle.len + 1) {
        var ok = true;
        for j in 0..needle.len {
            let k = i + j; if k < 0 || k >= hay.len || hay[k] != needle[j] { ok = false; break; }
        }
        if ok { return i; }
    }
    return -1;
}

inline fn count_m(s: const u8[:], pat: const u8[:]) -> i64 {
    var cnt: i64 = 0;
    var pos: i64 = 0;
    while pos < s.len {
        let h = find_m(s, pos, pat);
        if h < 0 { break; }
        cnt += 1;
        pos = h + pat.len;
    }
    return cnt;
}
