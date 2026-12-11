#!/bin/sh
# Fails unless the last non-empty line of README.md is the agent-proof line.
set -eu

expected='agent-proof b 16e93c43d28b'
readme="$(dirname "$0")/../README.md"

actual=$(grep -v '^[[:space:]]*$' "$readme" | tail -n 1)

if [ "$actual" != "$expected" ]; then
  echo "FAIL: last non-empty line of README.md is '$actual', expected '$expected'" >&2
  exit 1
fi

echo "PASS: README.md ends with '$expected'"
