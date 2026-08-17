#!/bin/bash
source "$HOME/.config/L.sh/settings.sh"
source "$L_SH_LIB_DIR/control_mpv.sh"
source "$L_SH_LIB_DIR/subsonic_client.sh"

list_track(){
  get_tracks | jq -r '."subsonic-response".randomSongs.song[] | "\( .id)|\(.title)"' | sed 's/^/track:/g'
}

run_track(){
  echo "$1" | awk -F'|' '{print $1, $2}' | (
    read track_id title
    replace_track_on_mpv "$(stream_track "$track_id")"
  )
}
