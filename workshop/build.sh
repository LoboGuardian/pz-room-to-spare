#!/bin/sh
# Lays out the Workshop upload folder in ~/Zomboid/Workshop/RoomToSpare.
# Upload it from the game's Workshop menu.
set -eu
repo=$(cd "$(dirname "$0")/.." && pwd)
out="${PZ_HOME:-$HOME/Zomboid}/Workshop/RoomToSpare"
# Steam writes the item id into workshop.txt on first upload; keep it.
id=$(grep '^id=' "$out/workshop.txt" 2>/dev/null || true)
mkdir -p "$out/Contents/mods"
rm -rf "$out/Contents/mods/RoomToSpare"
cp -R "$repo/mod/RoomToSpare" "$out/Contents/mods/"
cp "$repo/LICENSE" "$out/Contents/mods/RoomToSpare/"
cp "$repo/workshop/preview.png" "$repo/workshop/workshop.txt" "$out/"
[ -z "$id" ] || echo "$id" >> "$out/workshop.txt"
echo "$out"
