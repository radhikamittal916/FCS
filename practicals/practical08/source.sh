#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
rm -rf project backup fruits.txt
mkdir -p project/src project/docs
touch project/src/main.txt project/docs/readme.txt
find project
cp -r project backup
mv backup/docs backup/documents
ls backup
rm -r backup
printf 'apple\nbanana\ncherry\nbanana\n' > fruits.txt
cat -n fruits.txt
head -n 2 fruits.txt
tail -n 2 fruits.txt
grep -n banana fruits.txt
wc fruits.txt
sort fruits.txt | uniq -c
ls -l fruits.txt
chmod 600 fruits.txt
ls -l fruits.txt
stat -c '%A %U %n' fruits.txt
du -sh .
cp --help | head -4
help type | head -3
