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

On the R36S quiet streets reach the 60 pictures a second of the screen; busy ones run at about 48 to 57. The menu has a page for the picture, Display, "PS2 Graphics": glow, colour filter, frame rate (30 turns the interpolation off), resolution, screen shape, and full or simple shaders. What was chosen there is in `relcs/saves/settings.txt`.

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

## 繁體中文說明

這是 [reLCS](https://github.com/Polarrrris/reLCS)（《GTA：Liberty City Stories》PS2 版的反編譯專案）的 PortMaster 掌機包，為 R36S 製作。不含遊戲資料，請自備美版 PS2 光碟（SLUS-21423）。

**安裝**：從 [Releases](../../releases) 下載 `relcs.zip`，解壓縮到 `roms/ports/`（或透過 [PortMaster-Ports](https://github.com/Polarrrris/PortMaster-Ports) 來源用 PortMaster 安裝），再把光碟映像（`.iso` 或 `.chd`，檔名不限）複製到 `roms/ports/relcs/`，最後從 Ports 啟動。第一次啟動會從映像產生遊戲檔案，需要幾分鐘，並另外需要 1.9 GB；之後就可以刪除映像。

已在 R36S 上實際玩過，人車少的街道可達螢幕的每秒 60 張畫面，熱鬧的街道約 48 到 57 張；其他機型尚未測試。遊戲邏輯為每秒 30 次，中間的畫面由補幀產生；要關閉，在遊戲選單的 Display →「PS2 Graphics」頁把更新率設為 30；光暈、色彩濾鏡、解析度、畫面比例與著色器也在這一頁。預設使用簡易著色器，完整的會慢很多。

舊版 reLCS（`gtalcs`）已改名為 [reLCS-Legacy-PortMaster](https://github.com/Polarrrris/reLCS-Legacy-PortMaster)。新版直接讀光碟檔案、不需轉檔；舊版轉換過的檔案與存檔不能用在新版，兩者可以同時安裝。
