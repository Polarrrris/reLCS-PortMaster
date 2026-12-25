## Notes

The game is [reLCS](https://github.com/Polarrrris/reLCS), a decompilation of the PS2 version of GTA: Liberty City Stories, with a Vulkan renderer. The game logic runs at 30 Hz and the frames in between are interpolated, up to the screen's refresh rate.

Thanks to the re3/reVC project, aap for librw, and the PortMaster team.

## Installation

Copy all files of your own disc of the American PS2 version (SLUS-21423) into `ports/relcs/data/`, so that `SYSTEM.CNF` is in that folder. They take about 2 GB. The folder `MOVIES` can be left out, the movies aren't played.

If there is no room for the radio (`AUDIO/MUSIC`, 0.9 GB), it can be on another partition: put `AUDIO/MUSIC` into a folder there and write the path of that folder into `relcs/data2.txt`.

The files are used as they are. Files converted for the older reLCS (the port `gtalcs`) don't work, and neither do its saves; both ports can be installed side by side.

Saves are in `relcs/saves/`, the log of the last start in `relcs/log.txt`.
