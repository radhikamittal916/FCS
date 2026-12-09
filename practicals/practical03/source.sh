#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
echo "Current directory:"; pwd
mkdir -pv college/cse/sem1/fcs
cd college/cse; pwd
cd sem1/fcs; pwd
cd ../..; pwd
cd -; pwd
cd "$OLDPWD"; pwd
cd -
cd "$(dirname "$0")"
find college -type d
rmdir -v college/cse/sem1/fcs
rmdir -pv college/cse/sem1
