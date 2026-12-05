#!/bin/bash
list_ipackage() {
  pacman -Slq  | sed 's/^/ipackage:/'
}

run_ipackage() {
  local package="$1"
  sudo pacman -S "$package" --noconfirm
}
