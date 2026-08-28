#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
backup_dir="$HOME/.local-development-backup/$(date +%Y%m%d%H%M%S)"

backup_path() {
  local path="$1"
  if [ -e "$path" ] || [ -L "$path" ]; then
    mkdir -p "$backup_dir"
    cp -R "$path" "$backup_dir/"
    echo "Backed up $path to $backup_dir"
  fi
}

link_file() {
  local source="$1"
  local target="$2"

  mkdir -p "$(dirname "$target")"
  backup_path "$target"
  ln -sfn "$source" "$target"
  echo "Linked $target -> $source"
}

link_file "$repo_root/configs/bash_profile" "$HOME/.bash_profile"
link_file "$repo_root/configs/vscode/settings.json" "$HOME/Library/Application Support/Code/User/settings.json"

if [ ! -f "$HOME/.bash_profile.local" ]; then
  cp "$repo_root/configs/bash_profile.secrets.example" "$HOME/.bash_profile.local"
  chmod 600 "$HOME/.bash_profile.local"
  echo "Created $HOME/.bash_profile.local from example."
fi

echo "Done."
