SHELL := /usr/bin/env bash
.PHONY: test monitor diagnostics lint
test:
	bash tests/test_monitor.sh
monitor:
	bash bin/monitor.sh
diagnostics:
	bash bin/diagnostics.sh
lint:
	shellcheck bin/*.sh lib/*.sh tests/*.sh install.sh uninstall.sh
