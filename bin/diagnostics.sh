#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="${BASHOPS_REPORT_DIR:-$ROOT/reports}"
mkdir -p "$OUT"
FILE="$OUT/diagnostics-$(date +%Y%m%d-%H%M%S).txt"
{
 echo "BASHOPS DIAGNOSTICS"; date --iso-8601=seconds; hostname; uname -a
 echo; echo "== Uptime =="; uptime
 echo; echo "== Memory =="; free -h
 echo; echo "== Filesystems =="; df -hT
 echo; echo "== Top processes =="; ps -eo pid,ppid,user,%cpu,%mem,stat,comm --sort=-%cpu | head -n 11
 echo; echo "== Listening sockets =="; if command -v ss >/dev/null; then ss -lntup; else echo "ss unavailable"; fi
 echo; echo "== Failed systemd units =="; if systemctl is-system-running >/dev/null 2>&1; then systemctl --failed --no-pager || true; else echo "systemd not running"; fi
} > "$FILE"
echo "Diagnostics saved: $FILE"
