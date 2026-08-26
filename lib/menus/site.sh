#!/bin/bash
source "$HOME/.config/L.sh/settings.sh"
source "$L_SH_LIB_DIR/launch_webapp.sh"

list_site(){
  jq -r '.[].site' $L_SH_LIB_DIR/sites.json.d/*.json "$L_SH_LIB_DIR/sites.json" 2> /dev/null | sed 's/^/site:/'
}

run_site(){
  site="$( jq -r ".[] | select(.site == \"$1\")| .link " $L_SH_LIB_DIR/sites.json.d/*.json "$L_SH_LIB_DIR/sites.json" 2> /dev/null )"
  if [[ "$site" != '' ]];then
    launch_webapp "$site"
  fi
}
