#!/usr/bin/env bash
get_memory_usage() {
 awk '/^MemTotal:/ {t=$2} /^MemAvailable:/ {a=$2} END {if(t>0) printf "%d\n", ((t-a)*100/t); else print 0}' /proc/meminfo
}
