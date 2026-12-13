#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
LOG="${BASHOPS_LOG_DIR:-$ROOT/logs}"; REPORT="${BASHOPS_REPORT_DIR:-$ROOT/reports}"
DAYS="${RETENTION_DAYS:-14}"
[[ "$DAYS" =~ ^[0-9]+$ ]] || { echo "RETENTION_DAYS must be numeric" >&2; exit 2; }
echo "Will delete files older than $DAYS days from $LOG and $REPORT."
read -r -p 'Type DELETE to confirm: ' answer
[[ "$answer" == DELETE ]] || { echo "Cancelled."; exit 0; }
for dir in "$LOG" "$REPORT"; do
  [[ -d "$dir" ]] && find "$dir" -type f -mtime "+$DAYS" -print -delete
done
echo "Cleanup complete."
