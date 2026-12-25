#!/bin/bash
# pack.sh PROGRAM [CACHE] : relcs.zip for a release. PROGRAM: build-arm64/reLCS of reLCS, stripped. CACHE: folder with shaders compiled ahead (*.spv, from RW_VK_CACHE_DIR after a run with LCS_SIMPLE=1)
cd "$(dirname "$0")" || exit 1; P=$(realpath "$1") || exit 1; C=${2:+$(realpath "$2")}; W=$(mktemp -d); mkdir -p "$W/relcs/vkcache" "$W/relcs/data"
cp port/*.sh "$W/"; cp -r port/relcs/licenses "$W/relcs/"; cp port/port.json port/gameinfo.xml port/screenshot.jpg "$W/relcs/"; cp port/README.md "$W/relcs/relcs.md"; cp "$P" "$W/relcs/reLCS"
[ -n "$C" ] && cp "$C"/*.spv "$W/relcs/vkcache/"
echo "Copy the files of the PS2 disc here (SYSTEM.CNF, AUDIO, DATA, MODELS ...)." > "$W/relcs/data/PUT_GAME_FILES_HERE.txt"
chmod 755 "$W"/*.sh "$W/relcs/reLCS"; rm -f relcs.zip; (cd "$W" && zip -qr9 "$OLDPWD/relcs.zip" .); rm -r "$W"; ls -la relcs.zip
