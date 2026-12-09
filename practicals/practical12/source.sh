#!/usr/bin/env bash
set -e
echo "VirtualBox VM setup checklist:"
cat <<'EOF'
1. Install Oracle VirtualBox and download an Ubuntu ISO image.
2. Create a new VM named FCS-VM; select Linux / Ubuntu (64-bit).
3. Allocate 2048 MB RAM and 2 CPUs (adjust to host capacity).
4. Create a dynamically allocated VDI virtual disk (25 GB).
5. Start the VM and install Ubuntu.
6. Open the guest terminal and run the verification commands below.
EOF
echo "Virtualization verification:"
lscpu | grep -E "Hypervisor vendor|Virtualization type" || true
grep -c hypervisor /proc/cpuinfo || true
nproc
free -h | head -2
