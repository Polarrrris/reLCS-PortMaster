# reLCS-PortMaster

[reLCS](https://github.com/Polarrrris/reLCS) (GTA: Liberty City Stories, decompiled from the PS2 version) with its Vulkan renderer, packaged as a PortMaster port. Played on the R36S (Mali-G31, dArkOS); other devices are untested.

No game data is included. You need your own disc of the American PS2 version (SLUS-21423).

## Requirements

- aarch64 device with a Vulkan driver, SDL2 and glibc 2.38 or newer
- about 2 GB of space

## Install

1. Download `relcs.zip` from [Releases](../../releases) and unzip it into `roms/ports/`, or install it with PortMaster through the [PortMaster-Ports](https://github.com/Polarrrris/PortMaster-Ports) source.
2. Copy the image of your own American PS2 disc (SLUS-21423) into `roms/ports/relcs/`: an `.iso` (4.0 GB) or a `.chd` (about 1.1 GB), with any file name.
3. Start "GTA Liberty City Stories" from Ports. The first start makes the game's files from the image, which takes some minutes and needs 1.9 GB more. Then the game starts, and you can delete the image.

If the card has no room for both, unpack the `.iso` on a computer instead (7-Zip can) and copy its files into `relcs/data/`, so that `SYSTEM.CNF` is in that folder. `MOVIES` can be left out.

The game logic stays at 30 Hz and the frames in between are interpolated, up to the screen's refresh rate. The game starts with the simple shaders; the full ones are much slower. Every ten seconds the number of pictures a second is written to `relcs/log.txt`.

On the R36S quiet streets reach the 60 pictures a second of the screen; busy ones run at about 48 to 57. The menu has two pages for the picture under Display. "PS2 Graphics": glow, colour filter and the rest of the PS2's picture. "Graphics": frame rate (30 turns the interpolation off), resolution, screen shape, and full or simple shaders. What was chosen there is in `relcs/saves/settings.txt`.

`port/` has the port's files in the PortMaster repository layout. The program and the shaders compiled ahead are only in the release zip. `relcs/licenses/` holds the licenses of the libraries built into the program.

## Coming from the older reLCS (`gtalcs`)

The port based on the older reLCS is now [reLCS-Legacy-PortMaster](https://github.com/Polarrrris/reLCS-Legacy-PortMaster). This one is a different program: it reads the disc's files without conversion, and the converted files and saves of the older one don't work here. It has a folder and a start script of its own, so both can be installed.

## Build from source

```sh
git clone https://github.com/Polarrrris/reLCS.git
cd reLCS
ARM64=1 ./build.sh
cp build-arm64/reLCS /path/to/reLCS-PortMaster/port/relcs/	# aarch64-linux-gnu-strip makes it much smaller
```

This uses Docker with a Debian 13 cross compiler.
