#!/usr/bin/env bash
# Builds the mod into Releases/. With --install, it is also put in the
# game's Mods folder, replacing any other version of it.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

install=false
for arg in "$@"; do
    case $arg in
        --install) install=true ;;
        *) echo "Usage: $0 [--install]" >&2; exit 2 ;;
    esac
done

rm -f Releases/chestorganizerperish_*.zip
dotnet build -c Release ChestOrganizerPerish
ls Releases/chestorganizerperish_*.zip

if $install; then
    mods="${VINTAGE_STORY_DATA:-${XDG_CONFIG_HOME:-$HOME/.config}/VintagestoryData}/Mods"
    if [[ ! -d $mods ]]; then
        echo "Mods folder not found: $mods" >&2
        echo "Set VINTAGE_STORY_DATA to the game's data folder." >&2
        exit 1
    fi
    rm -f "$mods"/chestorganizerperish_*.zip
    cp -v Releases/chestorganizerperish_*.zip "$mods"/
    echo "Installed. Restart the game if it is running."
fi
