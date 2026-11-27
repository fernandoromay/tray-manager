#!/usr/bin/env bash
# One-command install for Tray Manager.
#   curl -fsSL https://raw.githubusercontent.com/fernandoromay/tray-manager/main/install.sh | bash
# Downloads the release tarball, copies the applet into the user applets folder
# (XDG_DATA_HOME or ~/.local/share) and compiles the translations.
# Nothing of the repository is kept; run it again to update.
set -euo pipefail

UUID="tray-manager@fernandoromay"
TAG="v0.1.0"
REPO="https://github.com/fernandoromay/tray-manager"
URL="${TRAY_MANAGER_URL:-$REPO/archive/refs/tags/$TAG.tar.gz}"
DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
APPDIR="$DATA_HOME/cinnamon/applets/$UUID"
LOCALEDIR="$DATA_HOME/locale"

for cmd in curl tar; do
    command -v "$cmd" >/dev/null 2>&1 || {
        echo "Error: $cmd is required." >&2
        exit 1
    }
done

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "Downloading Tray Manager $TAG..."
curl -fsSL "$URL" | tar -xz -C "$TMP"

TOPDIR="$(find "$TMP" -mindepth 1 -maxdepth 1 -type d | head -n1)"
SRC="$TOPDIR/$UUID/files/$UUID"
[ -f "$SRC/metadata.json" ] || {
    echo "Error: unexpected archive layout." >&2
    exit 1
}

echo "Installing to $APPDIR..."
rm -rf "$APPDIR"
mkdir -p "$APPDIR"
cp -r "$SRC/." "$APPDIR/"

if command -v msgfmt >/dev/null 2>&1; then
    shopt -s nullglob
    for po in "$APPDIR"/po/*.po; do
        lang="$(basename "$po" .po)"
        mkdir -p "$LOCALEDIR/$lang/LC_MESSAGES"
        msgfmt -c "$po" -o "$LOCALEDIR/$lang/LC_MESSAGES/$UUID.mo"
    done
    shopt -u nullglob
    echo "Translations compiled."
else
    echo "Note: msgfmt not found, skipping translations (install gettext to enable them)."
fi

echo "Tray Manager installed. Add it from System Settings > Applets."
echo "Remove the stock System Tray and XApp Status Applet first, see README.md."
