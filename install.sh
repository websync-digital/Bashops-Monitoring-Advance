#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
[[ "$EUID" -eq 0 ]] || { echo "Run: sudo $0" >&2; exit 1; }
id bashops >/dev/null 2>&1 || useradd --system --home-dir /nonexistent --shell /usr/sbin/nologin bashops
install -d -o root -g bashops -m 0750 /opt/bashops
cp -R "$ROOT/bin" "$ROOT/lib" "$ROOT/config" /opt/bashops/
chown -R root:bashops /opt/bashops; chmod -R u=rwX,g=rX,o= /opt/bashops
install -d -o bashops -g bashops -m 0750 /var/log/bashops /var/lib/bashops
install -m 0644 "$ROOT/systemd/"*.service "$ROOT/systemd/"*.timer /etc/systemd/system/
systemctl daemon-reload
systemctl enable --now bashops-monitor.timer
echo "Installed. Check with: systemctl status bashops-monitor.timer"
