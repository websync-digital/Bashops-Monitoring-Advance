#!/usr/bin/env bash
get_cpu_usage() {
 local u n s i w irq sirq st t1 idle1 t2 idle2 delta idle_delta
 read -r _ u n s i w irq sirq st _ < /proc/stat
 t1=$((u+n+s+i+w+irq+sirq+st)); idle1=$((i+w))
 sleep "${CPU_SAMPLE_SECONDS:-1}"
 read -r _ u n s i w irq sirq st _ < /proc/stat
 t2=$((u+n+s+i+w+irq+sirq+st)); idle2=$((i+w))
 delta=$((t2-t1)); idle_delta=$((idle2-idle1))
 (( delta > 0 )) || { echo 0; return; }
 echo $(((100*(delta-idle_delta))/delta))
}
