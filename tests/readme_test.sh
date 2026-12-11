#!/bin/sh
# Checks that README.md ends with the agent-proof line and a trailing newline.
set -eu
cd "$(dirname "$0")/.."
expected='agent-proof b 0643e5b39e13'
last=$(tail -n 1 README.md)
if [ "$last" != "$expected" ]; then
  echo "FAIL: last line of README.md is '$last', expected '$expected'" >&2
  exit 1
fi
if [ "$(tail -c 1 README.md | od -An -c | tr -d ' ')" != '\n' ]; then
  echo "FAIL: README.md does not end with a newline" >&2
  exit 1
fi
echo "PASS: README.md ends with '$expected'"
