#!/usr/bin/env bash
# Regenerate the translation template and refresh the existing .po files.
# Maintainer tool: run from anywhere inside the repository.
set -euo pipefail

cd "$(dirname "$0")/.."

UUID="tray-manager@fernandoromay"
PO_DIR="$UUID/files/$UUID/po"

mkdir -p "$PO_DIR"
rm -f "$PO_DIR/$UUID.pot"
cinnamon-xlet-makepot -o "$PO_DIR/$UUID.pot" "$UUID"

for po in "$PO_DIR"/*.po; do
    [ -e "$po" ] || continue
    msgmerge --quiet --update --backup=none "$po" "$PO_DIR/$UUID.pot"
    echo "Updated $(basename "$po")"
done

echo "Template written to $PO_DIR/$UUID.pot"
