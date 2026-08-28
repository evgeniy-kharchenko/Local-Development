#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
extensions_file="$repo_root/configs/vscode/extensions.txt"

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
