#!/bin/bash
source "$HOME/.config/L.sh/settings.sh"
source "$L_SH_LIB_DIR/launch_webapp.sh"
NOTES_SITE="https://www.carnivuth.org"

list_note(){
  curl -L "$NOTES_SITE/index.json"  | jq  '.[] | "\( .title)|\(.permalink)"' -r | sed 's/^/note:/'
}

run_note(){

  permalink=$(echo $1 | awk -F '|' '{print $2}');

  launch_webapp "$permalink"

}
