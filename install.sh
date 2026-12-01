#!/usr/bin/env bash
# Install a theme or a Design from this repository into iNiR.
#   bash install.sh            list what is here
#   bash install.sh hearth     install and apply the Hearth theme (with the Lantern Design it wears)
#   bash install.sh lantern    install the Lantern Design on its own
set -euo pipefail

root="$(cd "$(dirname "$0")" && pwd)"

list_all() {
    echo "In this repository:"
    for dir in "$root"/iris-themes/*/; do
        [ -f "$dir/theme.json" ] && echo "  $(basename "$dir")    iRiS theme"
    done
    for dir in "$root"/designs/*/; do
        [ -f "$dir/plugin.json" ] && echo "  $(basename "$dir")    iRiS Design"
    done
    echo
    echo "Install one with: bash install.sh <name>"
}

if [ $# -eq 0 ]; then
    list_all
    exit 0
fi

for kind in iris-themes designs; do
    if [ -f "$root/$kind/$1/install.sh" ]; then
        exec bash "$root/$kind/$1/install.sh"
    fi
done

echo "Nothing called '$1' here." >&2
list_all >&2
exit 1
