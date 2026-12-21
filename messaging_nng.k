namespace messaging_nng;
import std;
import .internal.messaging_nng_core;

struct EndpointResult {
    ok:          bool = false,
    rc:          i64  = 0,
    transport:   i64  = 0,
    is_listener: bool = false,
}

inline fn nng_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unsupported_nng_transport_url"; }
    if rc == 2 { return "incompatible_scalability_protocols"; }
    return "unknown_nng_error";
}

inline fn open_endpoint(
    url:         const u8[:],
    local_proto: i64,
    peer_proto:  i64,
    listen:      bool,
) -> EndpointResult {
    let tr = messaging_nng_core::parse_transport(url);
    if tr == 0 {
        return EndpointResult { ok: false, rc: 1, .. };
    }
    if !messaging_nng_core::compatible_pair(local_proto, peer_proto) {
        return EndpointResult { ok: false, rc: 2, transport: tr, .. };
    }
    return EndpointResult { ok: true, rc: 0, transport: tr, is_listener: listen };
}
