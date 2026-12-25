#!/bin/bash
# Built from https://github.com/Polarrrris/reLCS (Vulkan)

XDG_DATA_HOME=${XDG_DATA_HOME:-$HOME/.local/share}

if [ -d "/opt/system/Tools/PortMaster/" ]; then
  controlfolder="/opt/system/Tools/PortMaster"
elif [ -d "/opt/tools/PortMaster/" ]; then
  controlfolder="/opt/tools/PortMaster"
elif [ -d "$XDG_DATA_HOME/PortMaster/" ]; then
  controlfolder="$XDG_DATA_HOME/PortMaster"
else
  controlfolder="/roms/ports/PortMaster"
fi

source $controlfolder/control.txt
[ -f "${controlfolder}/mod_${CFW_NAME}.txt" ] && source "${controlfolder}/mod_${CFW_NAME}.txt"
get_controls

GAMEDIR="/$directory/ports/relcs"
cd "$GAMEDIR" || exit 1
mkdir -p data saves vkcache
[ -f log.txt ] && mv -f log.txt log-before.txt
exec > log.txt 2>&1

chmod +x reLCS
$ESUDO chmod 666 /dev/uinput
export SDL_GAMECONTROLLERCONFIG="$sdl_controllerconfig"
export LCS_DATA="$GAMEDIR/data" LCS_SAVE="$GAMEDIR/saves" RW_VK_CACHE_DIR="$GAMEDIR/vkcache"
# data2.txt: a second folder on another partition; it only has to hold AUDIO/MUSIC (the radio, 0.9 GB)
[ -f data2.txt ] && export LCS_DATA2="$(cat data2.txt)"
export LCS_SIMPLE=1       # short shaders
export LCS_SOFTEDGES=0    # 1: soft edges of leaves and fences as on the PS2, slower
export LCS_RATE=1         # pictures a second, every ten seconds in log.txt
export LCS_AUDIO_RATE=44100 LCS_AUDIO_BUFFER=4096   # what the sound mixer of the system has; two more blocks in reserve than SDL takes
ulimit -c 0

# No game files yet: they are taken from the player's PS2 disc, an .iso or .chd in this folder
if [ ! -f "$LCS_DATA/DATA/MAIN.SCM" ] || { [ ! -d "$LCS_DATA/AUDIO/MUSIC" ] && [ ! -d "$LCS_DATA2/AUDIO/MUSIC" ]; }; then
  source "$GAMEDIR/disc.sh"
  DISC_ID=SLUS_214.23 DISC_MB=1810 DISC_TO="$LCS_DATA" DISC_LAST=DATA
  disc_make() { "$GAMEDIR/ps2disc" files "$1" "$2" MOVIES; } # the movies aren't played
  disc_import || { pm_finish; exit 1; }
fi

$GPTOKEYB "reLCS" &
pm_platform_helper "$GAMEDIR/reLCS"
./reLCS

pm_finish
