import std;
import db_firestore from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var db = db_firestore::DocStore { .. };
    db_firestore::set_document(db, "a/1", 11);
    db_firestore::set_document(db, "a/1/b/2", 22);
    for i in 0..12 {
        var p: const u8[:] = "";
        var exp = false;
        var ex = false;
        var wv: i64 = 0;
        var wd: i64 = 0;
        if i == 0 { p = "a/1"; exp = true; ex = true; wv = 11; wd = 1; }
        else if i == 1 { p = "a/1/b/2"; exp = true; ex = true; wv = 22; wd = 2; }
        else if i == 2 { p = "a/9"; exp = true; ex = false; wv = 0; wd = 1; }
        else if i == 3 { p = "x/y/z/w"; exp = true; ex = false; wv = 0; wd = 2; }
        else if i == 4 { p = ""; exp = false; }
        else if i == 5 { p = "a"; exp = false; }
        else if i == 6 { p = "a/1/b"; exp = false; }
        else if i == 7 { p = "/a/1"; exp = false; }
        else if i == 8 { p = "a/1/"; exp = false; }
        else if i == 9 { p = "a//1"; exp = false; }
        else if i == 10 { p = "c/d/e/f/g"; exp = false; }
        else { p = "c/d/e/f/g/h"; exp = true; ex = false; wv = 0; wd = 3; }

        let r = db_firestore::get_document(db, 5, p);
        let post = if exp {
            r.rc == 0 && r.exists == ex && r.value == wv && r.depth == wd
        } else {
            r.rc > 0 && r.req_id == 5 && !r.exists
        };
        law(i, exp, r.ok, post);
    }
}
