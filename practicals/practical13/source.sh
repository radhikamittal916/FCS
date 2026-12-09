#!/usr/bin/env bash
set -e
echo "== CPU/process snapshot =="
top -b -n 1 | head -15
echo "== Memory, CPU and load =="
vmstat 1 5
free -h
cat /proc/loadavg
echo "== Short CPU-load demonstration =="
yes > /dev/null &
LOAD_PID=$!
sleep 3
top -b -n 1 | head -10
kill "$LOAD_PID" 2>/dev/null || true
wait "$LOAD_PID" 2>/dev/null || true
echo "== Disk and process information =="
grep -E 'sda|nvme' /proc/diskstats || true
df -h /
du -sh "$HOME"
ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -5
echo "Optional tools: install htop and sysstat to use htop and iostat."
if command -v htop >/dev/null 2>&1; then htop --version | head -1; fi
if command -v iostat >/dev/null 2>&1; then iostat; fi
