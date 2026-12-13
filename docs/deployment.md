# Deployment notes
Develop and test in GitHub Codespaces. For systemd scheduling, deploy to a Linux VM or server that runs systemd and has sudo access. Review `systemd/bashops-monitor.service` and `systemd/bashops-monitor.timer` before `sudo ./install.sh`. Alternatively, adapt `cron/bashops-cron`. Codespaces is ephemeral and does not guarantee systemd service-manager support.
