#!/usr/bin/env bash
set -e
mkdir -p cloud_demo
cd cloud_demo
echo "Hello from my cloud VM" > hello.txt
cat hello.txt
ls -l
whoami
pwd
uname -a
df -h /
free -h
uptime
