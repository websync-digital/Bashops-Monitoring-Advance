#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
source "$ROOT/lib/logging.sh"
source "$ROOT/lib/cpu.sh"
source "$ROOT/lib/memory.sh"
source "$ROOT/lib/disk.sh"
source "$ROOT/lib/network.sh"
source "$ROOT/config/monitor.conf"
LOG_DIR="${BASHOPS_LOG_DIR:-$ROOT/logs}"
REPORT_DIR="${BASHOPS_REPORT_DIR:-$ROOT/reports}"
mkdir -p "$LOG_DIR" "$REPORT_DIR"
LOG_FILE="$LOG_DIR/monitor.log"
init_logging "$LOG_FILE"
trap 'log_error "Failure near line $LINENO (exit $?)"' ERR
for pair in "CPU_THRESHOLD:$CPU_THRESHOLD" "MEMORY_THRESHOLD:$MEMORY_THRESHOLD" "DISK_THRESHOLD:$DISK_THRESHOLD"; do
  name="${pair%%:*}"; value="${pair#*:}"
  [[ "$value" =~ ^[0-9]+$ ]] && (( value <= 100 )) || { log_error "$name must be 0..100"; exit 2; }
done
cpu="$(get_cpu_usage)"
mem="$(get_memory_usage)"
disk="$(get_disk_usage "$DISK_PATH")"
rx="$(get_network_bytes rx "$NETWORK_INTERFACE")"
tx="$(get_network_bytes tx "$NETWORK_INTERFACE")"
{
  echo "BASHOPS SYSTEM HEALTH REPORT"
  echo "Generated: $(date --iso-8601=seconds)"
  echo "Host: $(hostname)"
  echo "CPU: ${cpu}% (threshold ${CPU_THRESHOLD}%)"
  echo "Memory: ${mem}% (threshold ${MEMORY_THRESHOLD}%)"
  echo "Disk ${DISK_PATH}: ${disk}% (threshold ${DISK_THRESHOLD}%)"
  echo "Network ${NETWORK_INTERFACE}: RX=${rx} bytes TX=${tx} bytes"
  echo
  echo "Top processes by CPU:"
  ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
} > "$REPORT_DIR/latest-report.txt"
log_info "Check complete CPU=${cpu}% MEMORY=${mem}% DISK=${disk}%"
(( cpu < CPU_THRESHOLD )) || log_alert "CPU threshold exceeded: ${cpu}%"
(( mem < MEMORY_THRESHOLD )) || log_alert "Memory threshold exceeded: ${mem}%"
(( disk < DISK_THRESHOLD )) || log_alert "Disk threshold exceeded: ${disk}%"
cat "$REPORT_DIR/latest-report.txt"
echo "Report: $REPORT_DIR/latest-report.txt"
