import std;
import db_firestore from "..";

fn main() {
    var db = db_firestore::DocStore { .. };
    assert(db_firestore::set_document(db, "users/u1", 10));
    assert(db_firestore::set_document(db, "users/u1/orders/o9", 99));

    let r1 = db_firestore::get_document(db, 1, "users/u1/orders/o9");
    assert(r1.ok && r1.exists && r1.value == 99 && r1.depth == 2);
    let r2 = db_firestore::get_document(db, 2, "users/u2");
    assert(r2.ok && !r2.exists && r2.depth == 1);

    let bad = db_firestore::get_document(db, 3, "users/u1/orders");
    assert(!bad.ok && bad.rc == 2 && bad.req_id == 3);
    assert(db_firestore::firestore_diagnostic(bad.rc) == "document path must have non-empty even segments");
    // edge coverage
    let inv = db_firestore::get_document(db, 0, "users/u1");
    assert(!inv.ok && inv.rc == 1 && db_firestore::firestore_diagnostic(inv.rc) == "invalid request id");
    print("E2E OK");
}
