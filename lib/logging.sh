#!/usr/bin/env bash
LOG_FILE="${LOG_FILE:-/dev/stderr}"
init_logging() { LOG_FILE="$1"; mkdir -p "$(dirname "$LOG_FILE")"; touch "$LOG_FILE"; chmod 640 "$LOG_FILE" 2>/dev/null || true; }
_log() { local level="$1"; shift; local line; line="$(date --iso-8601=seconds) [$level] $*"; printf '%s\n' "$line" | tee -a "$LOG_FILE"; }
log_info() { _log INFO "$@"; }
log_error() { _log ERROR "$@" >&2; }
log_alert() { _log ALERT "$@"; }
