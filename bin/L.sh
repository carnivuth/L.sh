#!/bin/bash
# menu main script
# the script relies on the existance of menu component X.sh with the following function defined:
# list_X that need to list the content for the menu display in the form X:<CONTENT>
# run_X function that will be run after the selected element is detected, the element is passed in the form <CONTENT>

set -x
source $HOME/.config/L.sh/settings.sh
standard_help_message(){
  echo "standard parameters for all menus"
  echo "-b menu backend: run under specific menu backend"
  echo "-h: print this message"
}

# get filters
menus=''
if [[ -n $@ ]];then
  for m in "$@";do
    if [[ -z $menus ]];then
      menus="-name $m.sh"
    else
      menus="$menus -or -name $m.sh"
    fi
  done
fi

# print elements
chosen="$(find "$MENU_DIR/" -name '*.sh' $menus | tr ' ' '\n' | parallel 'source {}; list_$(basename {} .sh)' | $MENU_BACKEND  "$PROMPT" )"
if [[ "$chosen" != '' ]];then
  echo $chosen | while IFS=':' read t element; do
  source "$MENU_DIR/$t.sh"
  run_$t "$element"
done
fi
