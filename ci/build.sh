#!/usr/bin/env bash
# build.sh SOURCES OUT: builds reLCS on aarch64 Debian 13 (the packages of packages.txt) and packs OUT/relcs.zip.
# SOURCES holds the checkouts of reLCS and PortMaster-Ports. Used by .github/workflows/build.yml.
set -euo pipefail
here=$(cd "$(dirname "$0")/.." && pwd)
sources=$(realpath "$1") out=$(realpath "$2")
export PORTS=$sources/PortMaster-Ports CXX=g++
(cd "$sources/reLCS" && env -u CXX ARM64=1 IN_CONTAINER=1 JOBS="$(nproc)" ./build.sh build-arm64)
program=$sources/reLCS/build-arm64/reLCS
"$PORTS/tools/check-program.sh" "$program"
strip -o "$out/reLCS" "$program"
"$here/pack.sh" "$out/reLCS" "$here/cache"
rm "$out/reLCS"; mv "$here/relcs.zip" "$out/"
