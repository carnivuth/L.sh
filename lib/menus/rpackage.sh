#!/bin/bash
list_rpackage() {
  pacman -Qeq  | sed 's/^/rpackage:/'
}

run_rpackage() {
  local package="$1"
  sudo pacman -Rns "$package" --noconfirm
}
