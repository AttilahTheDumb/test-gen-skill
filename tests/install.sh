#!/usr/bin/env bash
set -eu
base="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/.claude/commands"
cp -n "$base/test-gen.md" "$tmp/.claude/commands/"
cmp "$base/test-gen.md" "$tmp/.claude/commands/test-gen.md"
printf 'existing command\n' > "$tmp/.claude/commands/test-gen.md"
cp -n "$base/test-gen.md" "$tmp/.claude/commands/"
grep -qx 'existing command' "$tmp/.claude/commands/test-gen.md"
