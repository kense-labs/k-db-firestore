namespace db_firestore_core;

import std;

inline fn count_doc_segments(path: const u8[:]) -> i64 {
    if path.len == 0 || path[0] == 47 || path[path.len - 1] == 47 { return -1; }
    var segs:    i64 = 1;
    var seg_len: i64 = 0;
    for i in 0..path.len {
        if path[i] == 47 {
            if seg_len == 0 { return -1; }
            segs += 1;
            seg_len = 0;
        } else {
            seg_len += 1;
        }
    }
    if seg_len == 0 { return -1; }
    return segs;
}

inline fn path_hash(path: const u8[:]) -> i64 {
    var h: i64 = 146959;
    for i in 0..path.len {
        h = (h * 33 + (path[i] as! i64)) % 1000003;
    }
    return h;
}
