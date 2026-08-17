#!/bin/bash
source "$HOME/.config/L.sh/settings.sh"
source "$L_SH_LIB_DIR/launch_webapp.sh"

list_ghrepo(){
  gh repo list --json url | jq -r '.[].url' | sed 's/^/ghrepo:/'
}

run_ghrepo(){
  launch_webapp "$1"
}
