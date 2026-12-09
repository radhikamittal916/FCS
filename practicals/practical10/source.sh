#!/usr/bin/env bash
set -e
echo "Cloud instance information (run this on a cloud Linux VM):"
cat /etc/os-release | head -4
uname -r
nproc
free -h
df -h /
lscpu | grep -E "Hypervisor vendor|Virtualization type" || true
