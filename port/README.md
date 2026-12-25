## Notes

The game is [reLCS](https://github.com/Polarrrris/reLCS), a decompilation of the PS2 version of GTA: Liberty City Stories, with a Vulkan renderer. The game logic runs at 30 Hz and the frames in between are interpolated, up to the screen's refresh rate.

Thanks to the re3/reVC project, aap for librw, and the PortMaster team.

## Installation

1. Copy the image of your own American PS2 disc (SLUS-21423) into `roms/ports/relcs/`: an `.iso` (4.0 GB) or a `.chd` (about 1.1 GB), with any file name.
2. Start "GTA Liberty City Stories" from Ports. The first start makes the game's files from the image, which takes some minutes and needs 1.9 GB more. Then the game starts, and you can delete the image.

If the card has no room for both, unpack the `.iso` on a computer instead (7-Zip can) and copy its files into `relcs/data/`, so that `SYSTEM.CNF` is in that folder. `MOVIES` can be left out.

If there is no room for the radio (`AUDIO/MUSIC`, 0.9 GB), it can be on another partition: put `AUDIO/MUSIC` into a folder there and write the path of that folder into `relcs/data2.txt`.

The files are used as they are. Files converted for the older reLCS (the port `gtalcs`) don't work, and neither do its saves; both ports can be installed side by side.

Saves are in `relcs/saves/`, the log of the last start in `relcs/log.txt`.
