#!/usr/bin/env bash
set -euo pipefail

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

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is required: https://brew.sh"
  exit 1
fi

formulae=(
  anomalyco/tap/opencode
  ansible
  aom
  aribb24
  coreutils
  diffutils
  dive
  docker
  docker-completion
  docker-compose
  ffmpeg
  findutils
  frei0r
  gawk
  gh
  git-cliff
  git-lfs
  gitleaks
  gitversion
  glances
  gnu-sed
  go@1.21
  gron
  helm
  htop
  httpie
  icu4c@76
  icu4c@77
  iproute2mac
  jfrog-cli
  jpeg-xl
  jq
  k6
  kubectx
  kubernetes-cli
  libass
  libbluray
  libnghttp3
  libngtcp2
  librist
  libsoxr
  libvidstab
  llvm@19
  llvm@22
  mbedtls
  mise
  mmctl
  nginx
  opencore-amr
  openssl@1.1
  pipx
  podman-compose
  promptfoo
  pstree
  putty
  pyenv
  python-packaging
  python@3.11
  python@3.13
  qemu
  rav1e
  rtk
  rubberband
  rust
  s3cmd
  speex
  sponge
  srt
  tesseract
  theora
  unbound
  uv
  watch
  werf
  wget
  xvid
  yamllint
  yq
  zeromq
  zimg
)

casks=(
  altair-graphql-client
  android-commandlinetools
  claude-code
  devutils
  podman-desktop
  postman
  zulu@21
)

npm_packages=(
  @fission-ai/openspec@1.3.1
  @github/copilot@1.0.63
  @modelcontextprotocol/inspector@0.21.2
  @openai/codex@0.151.0
  opencommit@3.2.10
  typescript@5.9.3
)

echo "Installing Homebrew formulae..."
brew install "${formulae[@]}"

echo "Installing Homebrew casks..."
brew install --cask "${casks[@]}"

if command -v npm >/dev/null 2>&1; then
  echo "Installing global npm packages..."
  npm install -g "${npm_packages[@]}"
else
  echo "npm is not available; skipping global npm packages."
fi

echo "Done."
