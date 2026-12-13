#!/usr/bin/env bash
get_disk_usage() { df -P "${1:-/}" | awk 'NR==2 {gsub(/%/,"",$5); print $5}'; }
