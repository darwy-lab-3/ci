#!/bin/sh
# Checks that README.md ends with the expected last line.
set -eu
cd "$(dirname "$0")/.."
expected='agent-proof b ffe44ef3f116'
actual=$(tail -n 1 README.md)
if [ "$actual" != "$expected" ]; then
  echo "FAIL: README.md last line is '$actual', expected '$expected'" >&2
  exit 1
fi
echo "PASS: README.md ends with '$expected'"
