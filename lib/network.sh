#!/usr/bin/env bash
get_network_bytes() {
 local dir="$1" iface="$2" col
 case "$dir" in rx) col=2;; tx) col=10;; *) echo "Use rx or tx" >&2; return 2;; esac
 awk -v i="$iface" -v c="$col" '$1==i":" {print $c; found=1} END {if(!found) exit 1}' /proc/net/dev
}
