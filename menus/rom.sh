#!/bin/bash
source "$HOME/.config/scripts/settings.sh"

declare -A CORES
CORES[3ds]="$HOME/.config/retroarch/cores/citra_libretro.so"
CORES[nds]="$HOME/.config/retroarch/cores/melondsds_libretro.so"
CORES[psp]="$HOME/.config/retroarch/cores/ppsspp_libretro.so"
CORES[ps2]="$HOME/.config/retroarch/cores/pcsx2_libretro.so"
CORES[wii]="$HOME/.config/retroarch/cores/dolphin_libretro.so"

list_rom(){
  find "$HOME/roms/" -type f -name '*.iso' -or -name '*.nds' -or -name '*.3ds' | sed 's/^/rom:/g'
}

run_rom(){

  platform="$(basename "$(dirname "$1" )")"
  retroarch --libretro "${CORES[$platform]}" "$1"
}
