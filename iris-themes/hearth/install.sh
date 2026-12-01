#!/usr/bin/env bash
# Install the Hearth iRiS theme into iNiR and apply it, with the Lantern Design it wears.
# Usually run through the repository root: bash install.sh hearth
set -euo pipefail

id="hearth"
here="$(cd "$(dirname "$0")" && pwd)"
repo="$(cd "$here/../.." && pwd)"
dest="${XDG_CONFIG_HOME:-$HOME/.config}/inir/iris/themes"

# Hearth draws its Island with the Lantern Design. iRiS lists a theme that names a Design only once that Design is
# installed, so it goes in first.
bash "$repo/designs/lantern/install.sh"

mkdir -p "$dest"
if ! command -v inir >/dev/null 2>&1; then
    cp "$here/theme.json" "$dest/$id.json"
    echo "Copied to $dest/$id.json"
    echo "The inir command was not found: restart iNiR, then pick Hearth in iRiS Settings > Style > Themes."
    exit 0
fi

# Is the theme in the list iRiS keeps of your themes?
listed() {
    inir iris theme list 2>/dev/null | awk -F '\t' -v id="$id" '$1 == id { found = 1 } END { exit !found }'
}
# Wait up to $2 seconds for iRiS to list the theme ("listed") or to drop it ("unlisted").
wait_until() {
    for _ in $(seq 1 $(( ${2:-5} * 10 ))); do
        if [ "$1" = listed ] && listed; then return 0; fi
        if [ "$1" = unlisted ] && ! listed; then return 0; fi
        sleep 0.1
    done
    return 1
}

# iRiS reads its themes folder again only when the number of files in it changes, so a file that is
# just overwritten keeps its old values in the shell. Take the old copy away first, let iRiS drop it,
# then put the new one in and wait until iRiS has read it (and seen the Design it names).
if [ -f "$dest/$id.json" ]; then
    rm -f "$dest/$id.json"
    wait_until unlisted 5 || true
fi
cp "$here/theme.json" "$dest/$id.json"
echo "Copied to $dest/$id.json"
if ! wait_until listed 8; then
    # A plugin linked while the shell runs may wait for a restart before iRiS sees it.
    echo "Restarting iNiR so it picks up the Lantern Design..."
    inir restart >/dev/null 2>&1 || true
    if ! wait_until listed 30; then
        echo "iRiS has not picked the theme up. Make iRiS the active family (Super+Shift+W), then run:" >&2
        echo "  inir iris theme apply:$id" >&2
        exit 1
    fi
fi

# Lock screen layout: the iRiS preset (clock and chips on top, player and sign-in below).
# The layout is your own setting, not part of the theme; it goes first so the theme's light clock wins
# over the preset's bold one.
inir iris lock iris >/dev/null 2>&1 || echo "Could not set the lock layout; pick iRiS in the lock screen editor (inir iris lock edit)."

answer="$(inir iris theme apply:$id 2>&1 || true)"
case "$answer" in
    "" | *Unknown* | *rror*)
        echo "Could not apply Hearth: ${answer:-iNiR did not answer}" >&2
        exit 1
        ;;
esac
echo "Applied: $answer"
echo "Check with: inir iris theme list    (Hearth should say \"(active)\")"
