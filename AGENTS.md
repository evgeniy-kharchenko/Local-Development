# AGENTS.md

## Repository Purpose

This repository stores a personal local-development bootstrap configuration.
Keep it reproducible, readable, and free of secret values.

## Required Local Instruction

Follow `/Users/ruajdar/.codex/RTK.md` when the `rtk` command is available.
If `rtk` is unavailable in the current non-interactive shell, use normal shell
commands with explicit paths where needed.

## Security Rules

- Never commit real tokens, passwords, API keys, private keys, certificates, or
  kubeconfigs.
- Store real machine-local values in `~/.bash_profile.local` or another ignored
  local file.
- When copying shell configuration, replace secret values with references such
  as `${ARTIFACTORY_USER_PASSWORD}` or placeholder comments.
- Before committing, run `git diff --cached` and scan for credential-like
  strings.

## Editing Guidelines

- Prefer small, direct scripts over complex bootstrap frameworks.
- Keep scripts POSIX-ish Bash and safe to re-run.
- Back up user files before replacing or linking them.
- Document assumptions in `README.md` and keep `docs/installed-tools.md`
  aligned with install scripts.

## Verification

Useful checks before pushing:

```bash
bash -n scripts/*.sh
git diff --check
git status --short
```
