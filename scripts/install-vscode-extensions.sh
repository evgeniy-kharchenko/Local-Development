#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
extensions_file="$repo_root/configs/vscode/extensions.txt"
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

if command -v code >/dev/null 2>&1; then
  code_bin="code"
elif [ -x "/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code" ]; then
  code_bin="/Applications/Visual Studio Code.app/Contents/Resources/app/bin/code"
else
  echo "VS Code CLI was not found."
  exit 1
fi

while IFS= read -r extension; do
  [ -z "$extension" ] && continue
  case "$extension" in
    \#*) continue ;;
  esac

  extension_id="${extension%@*}"
  echo "Installing $extension_id"
  "$code_bin" --install-extension "$extension_id" --force
done < "$extensions_file"

echo "Done."
