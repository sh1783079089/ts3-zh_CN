#!/bin/bash
# build.sh - Compile .ts translation files to .qm binary files
# Requires: qt5-tools (provides lrelease)

set -e

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TS_DIR="$ROOT/ts"
QM_DIR="$ROOT/qm"

echo "==> Compiling translations..."
mkdir -p "$QM_DIR"
for f in "$TS_DIR"/*.ts; do
    name=$(basename "$f" .ts)
    lrelease "$f" -qm "$QM_DIR/$name.qm"
done

echo "==> Done: $(ls "$QM_DIR"/*.qm | wc -l) .qm files generated in $QM_DIR"
ls -lh "$QM_DIR"/*.qm
