#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
echo "== Memory status =="
free -h
if command -v vmstat >/dev/null 2>&1; then vmstat 1 5; else echo "vmstat is not installed."; fi
echo "== malloc() =="
gcc -Wall -Wextra malloc1.c -o malloc1
./malloc1
echo "== sbrk() =="
gcc -Wall -Wextra sbrk1.c -o sbrk1
./sbrk1
