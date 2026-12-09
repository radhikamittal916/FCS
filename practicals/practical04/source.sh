#!/usr/bin/env bash
set -e
echo "User and identity:"
whoami
id
id -un
echo "System:"
uname
uname -r
uname -a
hostname
tty || true
echo "Date and calendar:"
date
date "+%d-%m-%Y %H:%M:%S"
if command -v cal >/dev/null 2>&1; then cal; else python3 -m calendar; fi
echo "Uptime and memory:"
uptime
uptime -p
free -h
free -m
echo "Logged-in users and help:"
who
help pwd | head -4
ls --help | head -4
history 5 || true
echo "Note: su/sudo require appropriate accounts and permissions."
echo "Reboot is intentionally not run by this practical script."
