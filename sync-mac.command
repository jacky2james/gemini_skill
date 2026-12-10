#!/bin/bash
set -e

REPO_URL="https://github.com/jacky2james/gemini_skill.git"
REPO_DIR="$HOME/gemini_skill"
SKILLS_DEST="$HOME/.gemini/config/skills"

echo "=== Syncing Antigravity Global Skills (macOS) ==="

if [ -d "$REPO_DIR/.git" ]; then
  echo "Updating existing repo at $REPO_DIR..."
  git -C "$REPO_DIR" pull --ff-only
else
  echo "Cloning $REPO_URL to $REPO_DIR..."
  git clone "$REPO_URL" "$REPO_DIR"
fi

mkdir -p "$SKILLS_DEST"

for dir in "$REPO_DIR"/skills/*/; do
  [ -d "$dir" ] || continue
  name="$(basename "$dir")"
  echo "Syncing skill: $name"
  ln -sfn "${dir%/}" "$SKILLS_DEST/$name"
done

echo ""
echo "Done! All skills synced to:"
echo "  $SKILLS_DEST"
