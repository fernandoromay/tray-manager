#!/usr/bin/env bash
# Copy this applet into a cinnamon-spices-applets checkout, for release time.
#   ./tools/spices-sync.sh /path/to/cinnamon-spices-applets
set -euo pipefail

UUID="tray-manager@fernandoromay"
SPICES="${1:-}"

[ -n "$SPICES" ] || {
    echo "Usage: $0 /path/to/cinnamon-spices-applets" >&2
    exit 1
}
[ -d "$SPICES" ] || {
    echo "Not a directory: $SPICES" >&2
    exit 1
}

SRC="$(cd "$(dirname "$0")/.." && pwd)/$UUID"
rsync -a --delete "$SRC/" "$SPICES/$UUID/"
echo "Synced $UUID -> $SPICES/$UUID/"
