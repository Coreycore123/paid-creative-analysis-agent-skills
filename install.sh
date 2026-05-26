#!/usr/bin/env bash
set -euo pipefail

target="${1:-}"

case "$target" in
  codex)
    dest="$HOME/.codex/skills"
    ;;
  claude)
    dest="$HOME/.claude/skills"
    ;;
  openclaw)
    dest="$HOME/.openclaw/skills"
    ;;
  workbuddy)
    dest="$HOME/.workbuddy/skills"
    ;;
  trae)
    dest="$HOME/.trae/skills"
    ;;
  agents)
    dest="$HOME/.agents/skills"
    ;;
  *)
    echo "Usage: ./install.sh {codex|claude|openclaw|workbuddy|trae|agents}" >&2
    exit 1
    ;;
esac

mkdir -p "$dest"

for skill in \
  ad-creative-analysis-agent \
  ad-cover-title-audit \
  ad-body-copy-audit \
  ad-supporting-images-audit
do
  rm -rf "$dest/$skill"
  cp -R "$skill" "$dest/$skill"
  echo "Installed $skill -> $dest/$skill"
done

echo "Done."

