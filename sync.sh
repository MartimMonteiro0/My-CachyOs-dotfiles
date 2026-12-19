#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
SRC_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
DST_DIR="$REPO_DIR/.config"

# Explicit allowlist of ~/.config entries to track.
# Browsers, caches, and credential directories are intentionally excluded.
CONFIG_ITEMS=(
  alacritty
  background
  bat
  btop
  cachyos
  cachyos-hello.json
  cava
  environment.d
  fastfetch
  fish
  foot
  ghostty
  gtk-3.0
  gtk-4.0
  helix
  hypr
  kdeglobals
  kitty
  labwc
  luciole
  mango
  micro
  mimeapps.list
  niri
  nirimod
  noctalia
  nvim
  qt5ct
  qt6ct
  QtProject.conf
  scroll
  shelly
  starship.toml
  sway
  tmux
  umbriel
  user-dirs.dirs
  user-dirs.locale
  wezterm
  zed
)

DO_PUSH=false
COMMIT_MSG=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --push|-p)
      DO_PUSH=true
      shift
      ;;
    -m|--message)
      if [[ $# -lt 2 ]]; then
        echo "Error: $1 requires a commit message" >&2
        exit 1
      fi
      COMMIT_MSG="$2"
      DO_PUSH=true
      shift 2
      ;;
    -h|--help)
      cat <<'EOF'
Usage: ./sync.sh [OPTIONS]

Sync tracked configs from ~/.config into this repository.

Options:
  -p, --push            Commit and push changes to origin/main
  -m, --message "MSG"   Commit with custom message and push to origin/main
  -h, --help            Show this help message
EOF
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      exit 1
      ;;
  esac
done

mkdir -p "$DST_DIR"

for item in "${CONFIG_ITEMS[@]}"; do
  src="$SRC_DIR/$item"
  if [[ ! -e "$src" ]]; then
    continue
  fi

  if [[ -d "$src" ]]; then
    mkdir -p "$DST_DIR/$item"
    rsync -a --delete \
      --exclude='buffers/' \
      --exclude='backups/' \
      "$src/" "$DST_DIR/$item/"
  else
    rsync -a "$src" "$DST_DIR/$item"
  fi
done

cd "$REPO_DIR"
echo "Synced configs from $SRC_DIR -> $DST_DIR"
git status -s

if [[ "$DO_PUSH" == true ]]; then
  git add -A
  if git diff --cached --quiet; then
    echo "No changes to commit."
    exit 0
  fi

  if [[ -z "$COMMIT_MSG" ]]; then
    COMMIT_MSG="Update dotfiles ($(date '+%Y-%m-%d %H:%M'))"
  fi

  git commit -m "$COMMIT_MSG"
  git push origin main
fi
