#!/usr/bin/env bash
# Install the Lantern Design (the resting Island as a paper lantern) into iNiR.
# Usually run through the repository root (bash install.sh lantern) or by Hearth's installer, which wears it.
set -euo pipefail

id="lantern"
here="$(cd "$(dirname "$0")" && pwd)"
plugins="${XDG_DATA_HOME:-$HOME/.local/share}/inir/plugins"
shell="${XDG_CONFIG_HOME:-$HOME/.config}/quickshell/inir"

if [ ! -d "$shell/modules" ]; then
    echo "iNiR's shell was not found at $shell. Install iNiR first." >&2
    exit 1
fi
# A real folder under that name is someone else's plugin: never install over it.
if [ -e "$shell/modules/$id" ] && [ ! -L "$shell/modules/$id" ] && [ ! -f "$shell/modules/$id/.from-inir-themes" ]; then
    echo "$shell/modules/$id already exists and is not this Design. Nothing was changed." >&2
    exit 1
fi

# Plugins live in iNiR's plugins folder and are linked into the shell at their "provides" path, as the Hub does it.
mkdir -p "$plugins"
rm -rf "${plugins:?}/$id"
mkdir -p "$plugins/$id"
cp -r "$here/plugin.json" "$here/design.json" "$here/island" "$here/parts" "$plugins/$id/"
echo "Installed from https://github.com/polarisxb/inir-themes" > "$plugins/$id/.from-inir-themes"
ln -sfn "$plugins/$id" "$shell/modules/$id"

echo "Installed the Lantern Design at $plugins/$id"
echo "Wear it in iRiS Settings > Style > Design, or install Hearth, which wears it."
echo "If iNiR updates and the Design disappears, run this again."
