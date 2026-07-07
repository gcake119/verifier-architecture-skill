#!/usr/bin/env sh
set -eu

REPO_URL="${VERIFIER_ARCHITECTURE_REPO_URL:-https://github.com/gcake119/verifier-architecture-skill.git}"
CODEX_HOME="${CODEX_HOME:-$HOME/.codex}"
SKILLS_DIR="$CODEX_HOME/skills"
TARGET="$SKILLS_DIR/verifier-architecture"
TMP_DIR="$(mktemp -d)"

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

mkdir -p "$SKILLS_DIR"

if [ -d "$TARGET" ]; then
  BACKUP="$TARGET.backup-$(date +%Y%m%d-%H%M%S)"
  mv "$TARGET" "$BACKUP"
  echo "Backed up existing skill to $BACKUP"
fi

git clone --depth 1 "$REPO_URL" "$TMP_DIR/repo" >/dev/null 2>&1
cp -R "$TMP_DIR/repo/skills/verifier-architecture" "$TARGET"

echo "Installed verifier-architecture skill to $TARGET"
