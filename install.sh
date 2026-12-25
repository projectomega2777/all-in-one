#!/usr/bin/env bash
set -euo pipefail

AGENT="all"
SCOPE="global"
TARGET_DIR="$(pwd)"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --agent)
      AGENT="$2"
      shift 2
      ;;
    --scope)
      SCOPE="$2"
      shift 2
      ;;
    --target)
      TARGET_DIR="$2"
      shift 2
      ;;
    -h|--help)
      echo "Usage: ./install.sh [--agent all|opencode|antigravity|codex|claude] [--scope global|project] [--target <dir>]"
      exit 0
      ;;
    *)
      echo "Unknown argument: $1" >&2
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_SKILLS="$SCRIPT_DIR/skills"

if [[ ! -d "$SOURCE_SKILLS" ]]; then
  echo "Error: skills directory not found at $SOURCE_SKILLS" >&2
  exit 1
fi

copy_skills() {
  local label="$1"
  local dest="$2"
  local count=0
  mkdir -p "$dest"
  for skill_dir in "$SOURCE_SKILLS"/*/; do
    [[ -d "$skill_dir" ]] || continue
    local name
    name="$(basename "$skill_dir")"
    rm -rf "$dest/$name"
    cp -R "$skill_dir" "$dest/$name"
    count=$((count + 1))
  done
  echo "Installed $count skills for $label -> $dest"
}

case "$SCOPE" in
  global)
    case "$AGENT" in
      opencode)    copy_skills "OpenCode"    "$HOME/.config/opencode/skills" ;;
      antigravity) copy_skills "Antigravity" "$HOME/.gemini/config/skills" ;;
      codex)       copy_skills "Codex"       "$HOME/.agents/skills" ;;
      claude)      copy_skills "Claude Code" "$HOME/.claude/skills" ;;
      all)
        copy_skills "OpenCode"    "$HOME/.config/opencode/skills"
        copy_skills "Antigravity" "$HOME/.gemini/config/skills"
        copy_skills "Codex"       "$HOME/.agents/skills"
        copy_skills "Claude Code" "$HOME/.claude/skills"
        ;;
      *)
        echo "Invalid --agent: $AGENT" >&2
        exit 1
        ;;
    esac
    ;;
  project)
    case "$AGENT" in
      opencode)    copy_skills "OpenCode"    "$TARGET_DIR/.opencode/skills" ;;
      antigravity) copy_skills "Antigravity" "$TARGET_DIR/.agents/skills" ;;
      codex)       copy_skills "Codex"       "$TARGET_DIR/.agents/skills" ;;
      claude)      copy_skills "Claude Code" "$TARGET_DIR/.claude/skills" ;;
      all)
        # .agents/skills is discovered by Antigravity, Codex, and OpenCode without duplicate warnings.
        copy_skills "Antigravity / Codex / OpenCode" "$TARGET_DIR/.agents/skills"
        copy_skills "Claude Code"                    "$TARGET_DIR/.claude/skills"
        echo "Note: OpenCode also reads .agents/skills automatically. Use --agent opencode if you prefer .opencode/skills."
        ;;
      *)
        echo "Invalid --agent: $AGENT" >&2
        exit 1
        ;;
    esac
    ;;
  *)
    echo "Invalid --scope: $SCOPE (expected global or project)" >&2
    exit 1
    ;;
esac
