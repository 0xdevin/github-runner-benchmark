#!/usr/bin/env bash
# Every 5 s: the time, the aggregate /proc/stat cpu line (user nice system idle iowait irq softirq steal),
# CPU and I/O pressure, and dirty and writeback memory. One line per sample, to $1.
out="$1"
while :; do
  t="$(date -u +%s.%N)"
  cpu="$(head -1 /proc/stat)"
  pc="$(sed -n 's/^some avg10=\([0-9.]*\).*/\1/p' /proc/pressure/cpu 2>/dev/null | head -1)"
  pio="$(sed -n 's/^some avg10=\([0-9.]*\).*/\1/p' /proc/pressure/io 2>/dev/null | head -1)"
  dirty="$(awk '/^Dirty:/{print $2}' /proc/meminfo)"
  wb="$(awk '/^Writeback:/{print $2}' /proc/meminfo)"
  echo "$t|$cpu|cpu_psi=$pc|io_psi=$pio|dirty_kb=$dirty|writeback_kb=$wb" >> "$out"
  sleep 5
done
