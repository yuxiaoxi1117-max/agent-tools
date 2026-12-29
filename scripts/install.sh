#!/usr/bin/env bash
# Install every skill in this repo into an agent's personal skills folder.
# Usage: bash scripts/install.sh [claude|copilot|cursor|codex|agents|project]
#   claude   -> ~/.claude/skills     (Claude Code)
#   copilot  -> ~/.copilot/skills    (GitHub Copilot)
#   cursor   -> ~/.cursor/skills     (Cursor)
#   codex    -> ~/.codex/skills      (Codex)
#   agents   -> ~/.agents/skills     (shared: Copilot, Cursor, Codex)
#   project  -> ./.claude/skills     (current repo; read by Claude Code,
#                                     Copilot and Cursor)
set -euo pipefail
target="${1:-claude}"
case "$target" in
  claude)  dest="$HOME/.claude/skills" ;;
  copilot) dest="$HOME/.copilot/skills" ;;
  cursor)  dest="$HOME/.cursor/skills" ;;
  codex)   dest="$HOME/.codex/skills" ;;
  agents)  dest="$HOME/.agents/skills" ;;
  project) dest="$PWD/.claude/skills" ;;
  *) echo "unknown target: $target" >&2; exit 1 ;;
esac
root="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$dest"
for skill in "$root"/skills/*/; do
  name="$(basename "$skill")"
  rm -rf "$dest/$name"
  cp -r "$skill" "$dest/$name"
  echo "installed $name -> $dest/$name"
done
echo "Done. Start a new agent session; skills auto-trigger from their descriptions, or invoke one by name."
