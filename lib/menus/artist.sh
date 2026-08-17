#!/bin/bash
source "$HOME/.config/L.sh/settings.sh"
source "$L_SH_LIB_DIR/control_mpv.sh"
source "$L_SH_LIB_DIR/subsonic_client.sh"

list_artist(){
  get_artists | jq -r '."subsonic-response".artists.index[].artist[] | "\( .id)|\(.name)"' | sed 's/^/artist:/g'
}

run_artist(){
  first="TRUE"
  echo "$1" | awk -F'|' '{print $1, $2}' | (
    read id name
    get_tracks_from_artist "$id" | jq -r '."subsonic-response".album.song[].id' | while read track_id;do
      # play tracks
      if [[ $first == "TRUE" ]]; then
        replace_track_on_mpv "$(stream_track "$track_id")"
        first=FALSE
      else
        append_track_on_mpv "$(stream_track "$track_id")"
      fi
  done
  )
}
