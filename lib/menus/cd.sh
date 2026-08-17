#!/bin/bash
source "$HOME/.config/L.sh/settings.sh"
source "$L_SH_LIB_DIR/control_mpv.sh"

list_cd(){
  find /dev -name 'sr*' |  sed 's/^/cd:/g'
}

run_cd(){
  replace_track_on_mpv "cdda://$1"
}
