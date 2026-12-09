#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
gcc -Wall -Wextra process.c -o process
./process
