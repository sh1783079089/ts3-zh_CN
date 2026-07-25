#!/bin/bash
# install.sh - Copy compiled .qm files to TeamSpeak 3 translations directory
# Requires: root/sudo access to /opt/teamspeak3/translations/

set -e

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
QM_DIR="$ROOT/qm"
INSTALL_DIR="/opt/teamspeak3/translations"

if [ ! -d "$INSTALL_DIR" ]; then
    echo "Error: $INSTALL_DIR not found. Is TeamSpeak 3 installed?"
    exit 1
fi

echo "==> Installing Chinese translations..."
echo "    Source: $QM_DIR"
echo "    Target: $INSTALL_DIR"
sudo cp "$QM_DIR"/*_zh.qm "$INSTALL_DIR"

echo "==> Done. Installed files:"
ls -lh "$INSTALL_DIR"/*_zh.qm 2>/dev/null || echo "    (no zh files found after copy)"
