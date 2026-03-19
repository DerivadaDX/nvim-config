#!/usr/bin/env sh

set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
REPO_DIR=$(CDPATH= cd -- "$SCRIPT_DIR" && pwd)
TARGET="$HOME/.config/nvim"
BACKUP="${TARGET}.bkp"

log() {
  printf '%s\n' "$1"
}

fail() {
  printf '%s\n' "$1" >&2
  exit 1
}

mkdir -p "$(dirname -- "$TARGET")"

if [ -L "$TARGET" ]; then
  CURRENT_TARGET=$(readlink -f "$TARGET")

  if [ "$CURRENT_TARGET" = "$REPO_DIR" ]; then
    log "Symlink already points to $REPO_DIR"
    exit 0
  fi

  fail "Refusing to replace symlink: $TARGET -> $CURRENT_TARGET"
fi

if [ -e "$TARGET" ]; then
  if [ -e "$BACKUP" ]; then
    fail "Backup already exists: $BACKUP"
  fi

  mv "$TARGET" "$BACKUP"
  log "Moved existing path to backup: $BACKUP"
fi

ln -s "$REPO_DIR" "$TARGET"
log "Created symlink: $TARGET -> $REPO_DIR"
