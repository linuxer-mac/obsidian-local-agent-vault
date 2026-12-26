#!/usr/bin/env bash
set -euo pipefail
SRC="$(cd "$(dirname "$0")/.." && pwd)"
DEST="${1:-$HOME/Vault}"

mkdir -p "$DEST/00_收件箱" "$DEST/01_每日呈報" "$DEST/02_卡片盒" "$DEST/03_創作與項目" "$DEST/日記" "$DEST/視圖" "$DEST/說明" "$DEST/Templates" "$DEST/講義" "$DEST/.agents/skills/obsidian-architect"

for f in AGENTS.md 歸檔與拆卡規則.md README_先看這份.md; do
  [ -f "$DEST/$f" ] || cp "$SRC/$f" "$DEST/"
done
[ -f "$DEST/.agents/skills/obsidian-architect/SKILL.md" ] || cp "$SRC/.agents/skills/obsidian-architect/SKILL.md" "$DEST/.agents/skills/obsidian-architect/"
for f in "$SRC"/視圖/*.base "$SRC"/說明/*.md "$SRC"/Templates/*.md "$SRC"/講義/*.md; do
  rel="${f#$SRC/}"; [ -f "$DEST/$rel" ] || cp "$f" "$DEST/$rel"
done
echo "init complete: $DEST"
