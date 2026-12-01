#!/usr/bin/env bash
# Install the Hearth iRiS theme into iNiR and apply it.
# Usually run through the repository root: bash install.sh hearth
set -euo pipefail

here="$(cd "$(dirname "$0")" && pwd)"
dest="${XDG_CONFIG_HOME:-$HOME/.config}/inir/iris/themes"

mkdir -p "$dest"
cp "$here/theme.json" "$dest/hearth.json"
echo "Copied to $dest/hearth.json"

if command -v inir >/dev/null 2>&1; then
    # iRiS must be the active family for these to work.
    # Lock screen layout: the iRiS preset (clock and chips on top, player and sign-in below).
    # The layout is your own setting, not part of the theme; it goes first so the theme's light clock wins
    # over the preset's bold one.
    inir iris lock iris >/dev/null 2>&1 || echo "Could not set the lock layout; pick iRiS in the lock screen editor (inir iris lock edit)."
    inir iris theme apply:hearth || echo "Could not apply now; open iRiS Settings > Style > Themes and pick Hearth."
else
    echo "inir command not found; open iRiS Settings > Style > Themes and pick Hearth."
fi
