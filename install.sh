#!/usr/bin/env bash
# Install a theme from this repository into iNiR.
#   bash install.sh           list the themes
#   bash install.sh hearth    install and apply Hearth
set -euo pipefail

root="$(cd "$(dirname "$0")" && pwd)"

list_themes() {
    echo "Themes in this repository:"
    for dir in "$root"/iris-themes/*/; do
        [ -f "$dir/theme.json" ] || continue
        echo "  $(basename "$dir")    iRiS theme"
    done
    echo
    echo "Install one with: bash install.sh <name>"
}

if [ $# -eq 0 ]; then
    list_themes
    exit 0
fi

dir="$root/iris-themes/$1"
if [ ! -f "$dir/theme.json" ]; then
    echo "No theme called '$1'." >&2
    list_themes >&2
    exit 1
fi

exec bash "$dir/install.sh"
