# BashOps Monitoring Toolkit

A modular Linux Bash toolkit for resource monitoring, diagnostics, threshold alerts, reporting, cleanup, and scheduled execution.

## Requirements
Ubuntu/Linux, Bash 4+, `procps`, `coreutils`, `awk`, `df`; ShellCheck for linting. systemd installation requires a real systemd host and root privileges. GitHub Codespaces is suitable for development and tests, but may not run a full systemd manager.

## Run locally in Linux
```bash
chmod +x bin/*.sh tests/*.sh install.sh uninstall.sh
bash tests/test_monitor.sh
shellcheck bin/*.sh lib/*.sh tests/*.sh install.sh uninstall.sh
bash bin/monitor.sh
bash bin/diagnostics.sh
```

Edit `config/monitor.conf` to set thresholds, disk mount and network interface. The default interface is `lo`; choose an interface that exists on your host.

## Scheduling
On a systemd host, review the service and timer, then run `sudo ./install.sh`. Check with `systemctl status bashops-monitor.timer`. The cron example is in `cron/bashops-cron`; do not enable cron and systemd timer together unless duplicate runs are intended.

## Cleanup
`bin/cleanup.sh` asks for explicit `DELETE` confirmation and removes only old files from the configured logs and reports directories.

## Tests and CI
`tests/test_monitor.sh` checks memory, disk, network counters and logging on the current Linux host. GitHub Actions runs ShellCheck and these tests on pushes and pull requests.

## Safety
Monitoring is read-only. The cleanup script is interactive. The toolkit does not kill processes or modify network configuration. Review service paths and permissions before production installation.
