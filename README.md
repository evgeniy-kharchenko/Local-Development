# Local Development

Personal macOS development environment snapshot and bootstrap scripts.

This repository stores reproducible local settings without secret values:

- Homebrew CLI tools and casks
- global npm packages
- VS Code extensions and user settings
- a sanitized `.bash_profile`
- setup scripts for a new or refreshed workstation

Secrets are intentionally excluded. Put machine-local credentials into
`~/.bash_profile.local`; use `configs/bash_profile.secrets.example` as a guide.

## Quick Start

```bash
git clone https://github.com/evgeniy-kharchenko/Local-Development.git
cd Local-Development

./scripts/install-tools.sh
./scripts/install-vscode-extensions.sh
./scripts/setup-dotfiles.sh
```

Restart the terminal after `setup-dotfiles.sh`, or run:

```bash
source ~/.bash_profile
```

## Contents

- `AGENTS.md` - Codex/agent working instructions for this repository.
- `configs/bash_profile` - sanitized shell profile.
- `configs/bash_profile.secrets.example` - local secret variable template.
- `configs/vscode/settings.json` - VS Code user settings snapshot.
- `configs/vscode/extensions.txt` - VS Code extension IDs with versions.
- `docs/installed-tools.md` - local inventory captured from this machine.
- `scripts/install-tools.sh` - installs Homebrew formulae/casks and npm packages.
- `scripts/install-vscode-extensions.sh` - installs VS Code extensions.
- `scripts/setup-dotfiles.sh` - backs up and links shell/VS Code config files.

## Secret Handling

The committed `.bash_profile` references secret variables, but does not contain
their values. Create the local file once:

```bash
cp configs/bash_profile.secrets.example ~/.bash_profile.local
chmod 600 ~/.bash_profile.local
```

Then fill in real values locally. The repository `.gitignore` excludes
`*.local`, `.env*`, credentials, kubeconfigs, certificates, keys and common
tool caches.

## Refreshing The Snapshot

Run the helper after local changes:

```bash
./scripts/capture-current-state.sh
```

Review the diff before committing because generated local snapshots may include
new paths or organization-specific hostnames.
