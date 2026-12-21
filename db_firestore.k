namespace db_firestore;

import std;
import .internal.db_firestore_core;

struct DocStore {
    count:  i64     = 0,
    hashes: i64[16] = [0; 16],
    vals:   i64[16] = [0; 16],
}

struct DocReply {
    ok:     bool = false,
    rc:     i64  = 0,
    req_id: i64  = 0,
    exists: bool = false,
    value:  i64  = 0,
    depth:  i64  = 0,
}

inline fn firestore_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid request id"; }
    return "document path must have non-empty even segments";
}

inline fn set_document(db: DocStore&, path: const u8[:], val: i64) -> bool {
    let segs = db_firestore_core::count_doc_segments(path);
    if segs <= 0 || (segs & 1) != 0 || db.count >= 16 { return false; }
    let h = db_firestore_core::path_hash(path);
    for i in 0..db.count {
        if db.hashes[(i) & 15] == h { db.vals[(i) & 15] = val; return true; }
    }
    db.hashes[(db.count) & 15] = h;
    db.vals[(db.count) & 15] = val;
    db.count += 1;
    return true;
}

inline fn get_document(db: DocStore&, req_id: i64, path: const u8[:]) -> DocReply {
    if req_id <= 0 {
        return DocReply { ok: false, rc: 1, req_id: req_id, .. };
    }
    let segs = db_firestore_core::count_doc_segments(path);
    if segs <= 0 || (segs % 2) != 0 {
        return DocReply { ok: false, rc: 2, req_id: req_id, .. };
    }
    let h = db_firestore_core::path_hash(path);
    for i in 0..db.count {
        if db.hashes[(i) & 15] == h {
            return DocReply { ok: true, rc: 0, req_id: req_id, exists: true, value: db.vals[(i) & 15], depth: segs / 2 };
        }
    }
    return DocReply { ok: true, rc: 0, req_id: req_id, exists: false, value: 0, depth: segs / 2 };
}
