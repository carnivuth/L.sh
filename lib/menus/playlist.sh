#!/bin/bash
source "$HOME/.config/L.sh/settings.sh"
source "$L_SH_LIB_DIR/control_mpv.sh"
source "$L_SH_LIB_DIR/subsonic_client.sh"

list_playlist(){
  get_playlists | jq -r '."subsonic-response".playlists.playlist[] | "\( .id)|\(.name)"' |  sed 's/^/playlist:/g'
}

run_playlist(){
  first="TRUE"
  echo "$1" | awk -F'|' '{print $1, $2}' | (
    read id name
    get_tracks_from_playlist "$id" | jq -r '."subsonic-response".playlist.entry[].id' | while read track_id;do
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
