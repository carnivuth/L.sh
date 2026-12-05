#!/bin/bash

# List all available packages in pacman
list_package() {
  # Query the pacman database to list all available packages
  pacman -Slq  | sed 's/^/package:/'
}

# Install the selected package from the list
run_package() {
  local package="$1"
  echo "Installing package '$package'..."
  sudo pacman -S "$package"
}
