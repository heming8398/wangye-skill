#!/usr/bin/env bash
# wangye-skill 安装脚本：把本仓库（含上游）放到 doubao skills 目录
set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${1:-$HOME/.doubao/skills/wangye-skill}"

echo "→ 源目录: $SRC"
echo "→ 目标:   $DEST"

mkdir -p "$(dirname "$DEST")"
rm -rf "$DEST"
mkdir -p "$DEST"

cp -f "$SRC/SKILL.md" "$SRC/README.md" "$SRC/install.sh" "$DEST/" 2>/dev/null || true
if [ -d "$SRC/upstream" ]; then
  cp -a "$SRC/upstream" "$DEST/upstream"
else
  echo "→ 本地无 upstream，从 GitHub 拉取"
  tmp="$(mktemp -d)"
  curl -sSL -o "$tmp/a.zip" https://codeload.github.com/GitUser-Ov/app-craft-pro/zip/refs/heads/main
  curl -sSL -o "$tmp/b.zip" https://codeload.github.com/nextlevelbuilder/ui-ux-pro-max-skill/zip/refs/heads/main
  unzip -q "$tmp/a.zip" -d "$tmp/a"
  unzip -q "$tmp/b.zip" -d "$tmp/b"
  mkdir -p "$DEST/upstream"
  mv "$tmp/a/app-craft-pro-main" "$DEST/upstream/app-craft-pro"
  mv "$tmp/b/ui-ux-pro-max-skill-main/.claude/skills/ui-ux-pro-max" "$DEST/upstream/ui-ux-pro-max"
  rm -rf "$tmp"
fi

chmod +x "$DEST/install.sh" || true
du -sh "$DEST"
echo "✓ 装好了：$DEST/SKILL.md"
echo "  自检: cd $DEST/upstream/app-craft-pro && node scripts/setup.mjs --check"
