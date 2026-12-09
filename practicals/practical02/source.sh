#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
WORK="command_demo"
rm -rf "$WORK"
mkdir -p "$WORK/dir1" "$WORK/dir2"
cp file1.txt file2.txt "$WORK/dir1/"
echo "== cat / cat -n =="
cat "$WORK/dir1/file1.txt"
cat -n "$WORK/dir1/file1.txt"
echo "== concatenate and append =="
cat "$WORK/dir1/file1.txt" "$WORK/dir1/file2.txt" > "$WORK/combined.txt"
cat "$WORK/combined.txt"
echo "Additional line" >> "$WORK/combined.txt"
echo "== cp / mv / ls =="
cp "$WORK/combined.txt" "$WORK/dir2/"
cp -r "$WORK/dir1" "$WORK/copied_dir"
mv "$WORK/dir2/combined.txt" "$WORK/dir2/renamed.txt"
ls -la "$WORK"
echo "== touch / which / whereis / whatis =="
touch "$WORK/empty.txt"
which ls
whereis ls
whatis ls || true
echo "== rm demonstration (only inside command_demo) =="
rm -i "$WORK/empty.txt" < <(printf 'n\n') || true
