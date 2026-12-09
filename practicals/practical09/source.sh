#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
ROOT="$PWD/github_demo"
rm -rf "$ROOT"
mkdir -p "$ROOT"
git init --bare -b main "$ROOT/remote.git"
git init -b main "$ROOT/work"
git -C "$ROOT/work" config user.name "FCS Student"
git -C "$ROOT/work" config user.email "student@example.com"
echo "FCS GitHub practical" > "$ROOT/work/README.md"
git -C "$ROOT/work" add README.md
git -C "$ROOT/work" commit -m "Initial commit"
git -C "$ROOT/work" remote add origin "$ROOT/remote.git"
git -C "$ROOT/work" remote -v
git -C "$ROOT/work" push -u origin main
git clone "$ROOT/remote.git" "$ROOT/clone"
git -C "$ROOT/clone" config user.name "FCS Student"
git -C "$ROOT/clone" config user.email "student@example.com"
echo "Change from clone" >> "$ROOT/clone/README.md"
git -C "$ROOT/clone" add README.md
git -C "$ROOT/clone" commit -m "Update from clone"
git -C "$ROOT/clone" push
git -C "$ROOT/work" pull
git -C "$ROOT/work" log --oneline
echo "For GitHub: add your remote URL with: git remote add origin https://github.com/<username>/fcs-lab.git"
