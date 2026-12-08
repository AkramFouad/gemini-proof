#!/usr/bin/env bash
# gemini-proof v1.0 - Global Installer for Antigravity & Gemini CLI (macOS / Linux)
# Authored & Maintained by AKRAM-FOUAD

set -euo pipefail

TARGET_DIR="${1:-$HOME/.gemini}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="$SCRIPT_DIR/antigravity/global"
TARGET_GEMINI="$TARGET_DIR/GEMINI.md"
TARGET_REFS="$TARGET_DIR/gemini-proof-references"

echo ""
echo "====================================================="
echo "   gemini-proof v1.0  |  Crafted by AKRAM-FOUAD"
echo "   Evidence-First Execution System for Gemini Models"
echo "====================================================="
echo ""

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Missing source folder: $SOURCE_DIR" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"

# 1. Backup existing GEMINI.md
if [ -f "$TARGET_GEMINI" ]; then
  STAMP="$(date +%Y%m%d-%H%M%S)"
  BACKUP_PATH="$TARGET_DIR/GEMINI.md.backup-$STAMP"
  cp "$TARGET_GEMINI" "$BACKUP_PATH"
  echo "[BACKUP] Saved previous GEMINI.md -> $BACKUP_PATH"
fi

# 2. Copy references and resolve absolute paths
rm -rf "$TARGET_REFS"
cp -R "$SOURCE_DIR/gemini-proof-references" "$TARGET_REFS"

ABS_REF_PREFIX="$TARGET_REFS/"
sed -e "s|~/.gemini/gemini-proof-references/|$ABS_REF_PREFIX|g" \
    -e "s|~/.gemini/GEMINI.md|$TARGET_GEMINI|g" \
    "$SOURCE_DIR/GEMINI.md" > "$TARGET_GEMINI"

for f in "$TARGET_REFS"/*.md; do
  sed -i.bak "s|~/.gemini/gemini-proof-references/|$ABS_REF_PREFIX|g" "$f" && rm -f "$f.bak"
done

# 3. Verify all 7 files
REQUIRED=(
  "$TARGET_GEMINI"
  "$TARGET_REFS/playbooks-engineering.md"
  "$TARGET_REFS/playbooks-analysis.md"
  "$TARGET_REFS/craft-standards.md"
  "$TARGET_REFS/toolbox-and-github.md"
  "$TARGET_REFS/blender-3d.md"
  "$TARGET_REFS/failure-catalog.md"
)

for f in "${REQUIRED[@]}"; do
  if [ ! -s "$f" ]; then
    echo "Error: Verification failed for $f" >&2
    exit 1
  fi
done

echo "[OK] Installed gemini-proof v1.0 globally!"
echo "     Core:       $TARGET_GEMINI"
echo "     References: $TARGET_REFS (6 files verified)"
echo ""
echo "Next step: Open a new session in Antigravity or Gemini CLI."
echo ""
