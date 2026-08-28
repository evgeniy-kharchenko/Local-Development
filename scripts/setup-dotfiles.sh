#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
backup_dir="$HOME/.local-development-backup/$(date +%Y%m%d%H%M%S)"
domain_name="doomain"

while [ "$#" -gt 0 ]; do
  case "$1" in
    --domain)
      domain_name="${2:?--domain requires a value}"
      shift 2
      ;;
    -h|--help)
      echo "Usage: $0 [--domain doomain]"
      exit 0
      ;;
    *)
      echo "Unknown argument: $1"
      exit 1
      ;;
  esac
done

case "$domain_name" in
  *[!A-Za-z0-9._-]*|"")
    echo "--domain may contain only letters, numbers, dots, underscores and hyphens."
    exit 1
    ;;
esac

export DOMAIN_NAME="$domain_name"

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
  if [ "$domain_name" != "doomain" ]; then
    {
      printf '\n'
      printf 'export DOMAIN_NAME="%s"\n' "$domain_name"
      printf 'export ARTIFACTORY_HOST="artifactory.${DOMAIN_NAME}"\n'
      printf 'export TELEPORT_HOST="teleport.${DOMAIN_NAME}"\n'
      printf 'export DOMAIN_CA_BUNDLE="$HOME/.certs/cacert-${DOMAIN_NAME}.pem"\n'
    } >> "$HOME/.bash_profile.local"
  fi
  echo "Created $HOME/.bash_profile.local from example."
fi

echo "Done."
