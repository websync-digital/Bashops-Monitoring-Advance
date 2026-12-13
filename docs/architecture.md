# Architecture
`bin/` contains entry points. `lib/` contains reusable metric and logging functions. `config/` contains thresholds and host-specific settings. The monitor reads `/proc` and system utilities, writes a report and records threshold alerts. systemd timer or cron can schedule runs. GitHub Actions performs static linting and tests.
