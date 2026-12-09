#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
echo "== GCC single-file compile example =="
gcc -Wall -Wextra main.c hello.c add.c -o fcs_program
./fcs_program
echo "== Makefile build =="
make
./fcs_program
echo "== Timestamp commands =="
touch timestamp_demo.txt
stat timestamp_demo.txt
cat timestamp_demo.txt
touch -m timestamp_demo.txt
touch -a timestamp_demo.txt
stat timestamp_demo.txt
