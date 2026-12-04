#!/usr/bin/env bash
set -euo pipefail

TAP_REPO="${HRUN_TAP_REPO:-ice5kysl/homebrew-tap}"
INSTALL_DIR="${HRUN_BOT_INSTALL_DIR:-$HOME/.local/bin}"
VERSION="${HRUN_BOT_VERSION:-v0.3.0}"

info() { printf '\033[1;34m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33mwarn:\033[0m %s\n' "$*" >&2; }
fail() { printf '\033[1;31merror:\033[0m %s\n' "$*" >&2; exit 1; }

detect_platform() {
  local os arch
  os="$(uname -s | tr '[:upper:]' '[:lower:]')"
  arch="$(uname -m)"
  case "$os" in
    darwin|linux) ;;
    *) fail "Unsupported OS: $os (supported: macOS, Linux)" ;;
  esac
  case "$arch" in
    x86_64|amd64) arch="amd64" ;;
    arm64|aarch64) arch="arm64" ;;
    *) fail "Unsupported architecture: $arch (supported: arm64, amd64)" ;;
  esac
  printf '%s-%s' "$os" "$arch"
}

mkdir -p "$INSTALL_DIR"
PLATFORM="$(detect_platform)"
ASSET="hrun-bot-${PLATFORM}"
DOWNLOAD_URL="https://github.com/${TAP_REPO}/releases/download/hrun-bot-${VERSION}/${ASSET}"

TMP_BIN="$(mktemp "${TMPDIR:-/tmp}/hrun-bot.XXXXXX")"
trap 'rm -f "$TMP_BIN"' EXIT

info "Downloading ${ASSET} (${VERSION}) from ${TAP_REPO}..."
curl -fsSL "$DOWNLOAD_URL" -o "$TMP_BIN"
chmod 755 "$TMP_BIN"
mv "$TMP_BIN" "$INSTALL_DIR/hrun-bot"
info "Installed: $INSTALL_DIR/hrun-bot"
"$INSTALL_DIR/hrun-bot" -version || true

case ":$PATH:" in
  *":$INSTALL_DIR:"*) ;;
  *)
    warn "$INSTALL_DIR is not in your PATH. Add this line to your ~/.zshrc or ~/.bashrc:"
    printf '  export PATH="%s:$PATH"\n' "$INSTALL_DIR"
    ;;
esac

info "Done! Configure ~/.hrun/bot.yaml (chmod 600), verify with 'hrun-bot doctor', and run: hrun-bot -config ~/.hrun/bot.yaml"
