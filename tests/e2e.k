import std;
import messaging_nng from "..";

fn main() {
    // 01: valid REQ/REP over tcp and PUB/SUB over inproc
    let r1 = messaging_nng::open_endpoint("tcp://127.0.0.1:5555", 1, 2, false);
    assert(r1.ok && r1.transport == 3 && !r1.is_listener);
    let r2 = messaging_nng::open_endpoint("inproc://events", 3, 4, true);
    assert(r2.ok && r2.transport == 1 && r2.is_listener);

    // 02: diagnostics for incompatible protocols and unsupported scheme
    let e1 = messaging_nng::open_endpoint("tcp://127.0.0.1:5555", 1, 1, false);
    assert(!e1.ok && e1.rc == 2 && messaging_nng::nng_diagnostic(e1.rc) == "incompatible_scalability_protocols");
    let e2 = messaging_nng::open_endpoint("udp://127.0.0.1:5555", 7, 7, true);
    assert(!e2.ok && e2.rc == 1 && messaging_nng::nng_diagnostic(e2.rc) == "unsupported_nng_transport_url");

    // 03: PAIR/PAIR over ipc
    let r3 = messaging_nng::open_endpoint("ipc:///tmp/k.sock", 7, 7, true);
    assert(r3.ok && r3.transport == 2);
    // diagnostic coverage
    assert(messaging_nng::nng_diagnostic(0) == "ok");
    assert(messaging_nng::nng_diagnostic(1) == "unsupported_nng_transport_url");
    assert(messaging_nng::nng_diagnostic(2) == "incompatible_scalability_protocols");
    assert(messaging_nng::nng_diagnostic(99) == "unknown_nng_error");
    assert(messaging_nng::nng_diagnostic(-1) == "unknown_nng_error");
    print("E2E OK");
}
