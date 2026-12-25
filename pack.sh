#!/bin/bash
# pack.sh PROGRAM [CACHE] : relcs.zip for a release. PROGRAM: build-arm64/reLCS of reLCS, stripped. CACHE: folder with shaders compiled ahead (*.spv, from RW_VK_CACHE_DIR after a run with LCS_SIMPLE=1)
cd "$(dirname "$0")" || exit 1; P=$(realpath "$1") || exit 1; C=${2:+$(realpath "$2")}; W=$(mktemp -d); mkdir -p "$W/relcs/vkcache"
cp port/*.sh "$W/"; cp -r port/relcs/licenses "$W/relcs/"; cp port/port.json port/gameinfo.xml port/screenshot.jpg "$W/relcs/"; cp port/README.md "$W/relcs/relcs.md"; cp "$P" "$W/relcs/reLCS"
[ -n "$C" ] && cp "$C"/*.spv "$W/relcs/vkcache/"
"${PORTS:-../PortMaster-Ports}/disc/add.sh" "$W/relcs" || exit 1 # PORTS: a checkout of https://github.com/Polarrrris/PortMaster-Ports
chmod 755 "$W"/*.sh "$W/relcs/reLCS"; rm -f relcs.zip; (cd "$W" && zip -qr9 "$OLDPWD/relcs.zip" .); rm -r "$W"; ls -la relcs.zip
