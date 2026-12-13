#!/usr/bin/env bash
set -Eeuo pipefail
[[ "$EUID" -eq 0 ]] || { echo "Run: sudo $0" >&2; exit 1; }
systemctl disable --now bashops-monitor.timer 2>/dev/null || true
rm -f /etc/systemd/system/bashops-monitor.service /etc/systemd/system/bashops-monitor.timer
systemctl daemon-reload
rm -rf /opt/bashops
echo "Removed program and timer. Logs and service account were retained."
