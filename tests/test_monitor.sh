#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/memory.sh"; source "$ROOT/lib/disk.sh"; source "$ROOT/lib/network.sh"; source "$ROOT/lib/logging.sh"
fail(){ echo "FAIL: $*" >&2; exit 1; }
m="$(get_memory_usage)"; [[ "$m" =~ ^[0-9]+$ ]] && ((m<=100)) || fail "memory metric"
echo "PASS memory metric"
d="$(get_disk_usage /)"; [[ "$d" =~ ^[0-9]+$ ]] && ((d<=100)) || fail "disk metric"
echo "PASS disk metric"
rx="$(get_network_bytes rx lo)"; tx="$(get_network_bytes tx lo)"
[[ "$rx" =~ ^[0-9]+$ && "$tx" =~ ^[0-9]+$ ]] || fail "network metric"
echo "PASS network counters"
tmp="$(mktemp)"; init_logging "$tmp"; log_info "test event" >/dev/null
grep -q '\[INFO\] test event' "$tmp" || fail "logging"; rm -f "$tmp"
echo "PASS logging"
echo "All tests passed."
