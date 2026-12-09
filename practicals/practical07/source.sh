#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
REPO="fcs-repo"
rm -rf "$REPO"
git -C "$PWD" init -b main "$REPO"
git -C "$REPO" config user.name "FCS Student"
git -C "$REPO" config user.email "student@example.com"
cp notes.txt "$REPO/notes.txt"
git -C "$REPO" status
git -C "$REPO" add notes.txt
git -C "$REPO" status -s
git -C "$REPO" commit -m "Add notes file"
echo "More Linux commands practised" >> "$REPO/notes.txt"
git -C "$REPO" diff
git -C "$REPO" add notes.txt
git -C "$REPO" commit -m "Update notes"
git -C "$REPO" log --oneline
git -C "$REPO" show --stat
