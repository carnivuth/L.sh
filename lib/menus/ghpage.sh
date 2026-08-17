#!/bin/bash
source "$HOME/.config/L.sh/settings.sh"
source "$L_SH_LIB_DIR/launch_webapp.sh"

list_ghpage(){
  gh repo list --json homepageUrl | jq '[.[].homepageUrl | select(length > 0)][]' -r | sed 's/^/ghpage:/g'
}

run_ghpage(){
  launch_webapp "$1"
}
