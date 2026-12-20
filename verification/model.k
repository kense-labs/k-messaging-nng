import std;
import messaging_nng from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let urls = ["inproc://a", "tcp://127.0.0.1:1", "http://bad"];
    let locals = [1, 3, 7];
    let peers = [1, 2, 4, 7];
    for ui in 3 {
        for li in 3 {
            for pi in 4 {
                let r = messaging_nng::open_endpoint(urls[ui], locals[li], peers[pi], true);
                let compat = (locals[li] == 1 && peers[pi] == 2) || (locals[li] == 3 && peers[pi] == 4) || (locals[li] == 7 && peers[pi] == 7);
                let exp = ui < 2 && compat;
                let post = if exp { r.rc == 0 && r.transport > 0 } else { r.rc != 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
