#!/usr/bin/env bash
#
# claude-desk installer
#
# - Initializes your brain root (BRAIN.md, CHANGELOG.md, projects/, _archive/)
# - Installs the four lifecycle skills into ~/.claude/skills with {{BRAIN_ROOT}} resolved
#
# Usage:
#   ./install.sh                 # interactive, prompts for the brain root
#   ./install.sh /path/to/brain  # non-interactive
#
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

# --- 1. resolve brain root --------------------------------------------------
BRAIN_ROOT="${1:-}"
if [ -z "$BRAIN_ROOT" ]; then
  default="$HOME/brain"
  printf "Where should your brain live? [%s] " "$default"
  read -r answer
  BRAIN_ROOT="${answer:-$default}"
fi
# expand ~ and make absolute
BRAIN_ROOT="${BRAIN_ROOT/#\~/$HOME}"
mkdir -p "$BRAIN_ROOT"
BRAIN_ROOT="$(cd "$BRAIN_ROOT" && pwd)"
echo "Brain root: $BRAIN_ROOT"

# --- 2. scaffold the brain root (never overwrite existing files) ------------
mkdir -p "$BRAIN_ROOT/projects" "$BRAIN_ROOT/_archive"

if [ ! -f "$BRAIN_ROOT/BRAIN.md" ]; then
  today="$(date "+%Y-%m-%d")"
  sed "s/^Last updated: YYYY-MM-DD/Last updated: $today/" \
    "$REPO_DIR/templates/BRAIN.md" > "$BRAIN_ROOT/BRAIN.md"
  echo "Created BRAIN.md"
else
  echo "BRAIN.md already exists — left untouched"
fi

if [ ! -f "$BRAIN_ROOT/CHANGELOG.md" ]; then
  printf "# CHANGELOG\n\n" > "$BRAIN_ROOT/CHANGELOG.md"
  echo "Created CHANGELOG.md"
else
  echo "CHANGELOG.md already exists — left untouched"
fi

# --- 3. install skills with {{BRAIN_ROOT}} resolved ------------------------
mkdir -p "$SKILLS_DEST"
# sed-safe escaping of the replacement string
esc_root="$(printf '%s' "$BRAIN_ROOT" | sed -e 's/[\/&]/\\&/g')"

for skill_dir in "$REPO_DIR"/skills/*/; do
  name="$(basename "$skill_dir")"
  dest="$SKILLS_DEST/$name"
  if [ -e "$dest" ] && [ ! -d "$dest/.ccbrain" ]; then
    echo "WARN: $dest exists and was not installed by claude-desk — skipping"
    continue
  fi
  rm -rf "$dest"
  mkdir -p "$dest/.ccbrain"
  sed "s/{{BRAIN_ROOT}}/$esc_root/g" "$skill_dir/SKILL.md" > "$dest/SKILL.md"
  echo "Installed skill: $name"
done

echo
echo "Done. Add this to your ~/.claude/CLAUDE.md so Claude knows where the brain is:"
echo "  BRAIN_ROOT: $BRAIN_ROOT"
echo "Then start a session and run /last."
