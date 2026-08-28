#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
code_bin=""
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
fi

if [ -n "$code_bin" ]; then
  "$code_bin" --list-extensions --show-versions > "$repo_root/configs/vscode/extensions.txt"
fi

if [ -f "$HOME/Library/Application Support/Code/User/settings.json" ]; then
  cp "$HOME/Library/Application Support/Code/User/settings.json" "$repo_root/configs/vscode/settings.json"
fi

{
  echo "# Installed Tools Snapshot"
  echo
  echo "Captured from $HOME on $(date +%Y-%m-%d). Review before committing."
  echo
  echo "## Homebrew Formulae"
  echo
  echo '```text'
  command -v brew >/dev/null 2>&1 && brew leaves || true
  echo '```'
  echo
  echo "## Homebrew Casks"
  echo
  echo '```text'
  command -v brew >/dev/null 2>&1 && brew list --cask || true
  echo '```'
  echo
  echo "## Global npm Packages"
  echo
  echo '```text'
  command -v npm >/dev/null 2>&1 && npm list -g --depth=0 || true
  echo '```'
  echo
  echo "## pyenv Versions"
  echo
  echo '```text'
  command -v pyenv >/dev/null 2>&1 && pyenv versions --bare || true
  echo '```'
  echo
  echo "## pipx"
  echo
  echo '```text'
  command -v pipx >/dev/null 2>&1 && pipx list || true
  echo '```'
} > "$repo_root/docs/installed-tools.md"

echo "State captured. Review diffs for secrets before committing."
