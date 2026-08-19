#!/bin/sh
# Hosho installer — downloads the hosho binary for this machine and starts nothing.
#   curl -fsSL https://raw.githubusercontent.com/HOSHO-AI/install/main/install.sh | sh
# It does exactly two things: download ./hosho, tell you to run it. No sudo, no PATH edits.
set -eu

REPO="HOSHO-AI/install"
VERSION="${HOSHO_VERSION:-latest}"

os=$(uname -s); arch=$(uname -m)
case "$os" in
  Darwin) os=darwin ;;
  Linux)  os=linux ;;
  *) echo "unsupported OS: $os (darwin/linux only)" >&2; exit 1 ;;
esac
case "$arch" in
  arm64|aarch64) arch=arm64 ;;
  x86_64|amd64)  arch=x64 ;;
  *) echo "unsupported architecture: $arch" >&2; exit 1 ;;
esac

asset="hosho-${os}-${arch}"
if [ "$VERSION" = "latest" ]; then
  url="https://github.com/${REPO}/releases/latest/download/${asset}"
else
  url="https://github.com/${REPO}/releases/download/${VERSION}/${asset}"
fi

echo "downloading ${asset} (${VERSION})..."
curl -fL --progress-bar -o hosho "$url"
chmod +x hosho
echo ""
echo "done — hosho is in this directory."
echo "next:"
echo "  ./hosho install"
