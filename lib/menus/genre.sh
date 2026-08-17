#!/bin/bash
source "$HOME/.config/L.sh/settings.sh"
source "$L_SH_LIB_DIR/control_mpv.sh"
source "$L_SH_LIB_DIR/subsonic_client.sh"

list_genre(){
  get_genres | jq -r '."subsonic-response".genres.genre[].value' |  sed 's/^/genre:/g'
}

run_genre(){
  first="TRUE"
  echo "$1" |  (
    read name
    get_tracks_from_genre "$name" | jq -r '."subsonic-response".songsByGenre.song[].id' | while read track_id; do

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
