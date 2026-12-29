#!/bin/bash
source "$HOME/.config/L.sh/settings.sh"

function list_network(){
  nmcli device wifi rescan;
  nmcli -t -f name connection show --active | sed 's/^/network:/g'
}

function run_network(){
  network="$1"
  if [ "$(nmcli connection | grep "$network")" != "" ]; then
    nmcli device wifi rescan
    nmcli device wifi connect "$network"
  fi
}
