#!/usr/bin/env bash
#
# DiskSpace Hunter installer
# Usage: curl -fsSL https://raw.githubusercontent.com/Sliptval/diskspace-hunter/main/install.sh | sudo bash

set -euo pipefail

REPO="Sliptval/diskspace-hunter"
DEST="${DSH_INSTALL_DIR:-/usr/local/bin}/dsh"
URL="https://raw.githubusercontent.com/${REPO}/main/dsh"

if [[ $EUID -ne 0 && ! -w $(dirname "$DEST") ]]; then
  echo "install.sh: no write access to $(dirname "$DEST") — run with sudo," >&2
  echo "or set DSH_INSTALL_DIR to a writable directory." >&2
  exit 1
fi

echo "Downloading dsh -> $DEST"
if command -v curl >/dev/null 2>&1; then
  curl -fsSL "$URL" -o "$DEST"
elif command -v wget >/dev/null 2>&1; then
  wget -qO "$DEST" "$URL"
else
  echo "install.sh: need curl or wget" >&2
  exit 1
fi

chmod 755 "$DEST"
echo "Installed: $("$DEST" --version)"
echo "Try it:    dsh /var"
