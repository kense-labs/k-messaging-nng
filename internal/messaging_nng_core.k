namespace messaging_nng_core;
import std;

// Proto IDs: 1=REQ, 2=REP, 3=PUB, 4=SUB, 5=PUSH, 6=PULL, 7=PAIR
inline fn compatible_pair(a: i64, b: i64) -> bool {
    if (a == 1 && b == 2) || (a == 2 && b == 1) { return true; }
    if (a == 3 && b == 4) || (a == 4 && b == 3) { return true; }
    if (a == 5 && b == 6) || (a == 6 && b == 5) { return true; }
    if a == 7 && b == 7 { return true; }
    return false;
}

// Transport ID: 1=inproc, 2=ipc, 3=tcp, 0=invalid
inline fn parse_transport(url: const u8[:]) -> i64 {
    if url.len > 9 && url[..9] == "inproc://" { return 1; }
    if url.len > 6 && url[..6] == "ipc://" { return 2; }
    if url.len > 6 && url[..6] == "tcp://" { return 3; }
    return 0;
}
