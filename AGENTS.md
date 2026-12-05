## Overview
This repository contains a simple yet powerful Bash script, `L.sh`, that leverages a strategy pattern to dynamically display and operate on lists of elements. Users can define custom behavior through component `menu` scripts that integrate seamlessly with the `L.sh` core.

## Core Script: `L.sh`
The purpose of `L.sh` is to:
1. Dynamically gather menus defined as Bash scripts.
2. Invoke the appropriate `list_X` function for displaying content and `run_X` for executing logic upon selecting an element.

### Features
- **Modular Design**: Allows users to define custom menu scripts (`X.sh`).
- **Dynamic Menus**: Filters and integrates functionality dynamically across defined menus.
- **Strategy Pattern**: Encapsulates the behavior of listing and operating on elements via the menu script's functions.

## Menu Scripts (`X.sh`)
Each custom menu script (`X.sh`) must define the following:
- **`list_X`**: Lists available elements for the menu. Outputs should be in the form:
  ```
  X:<CONTENT>
  ```
- **`run_X <CONTENT>`**: Executes logic associated with the selected element (based on `<CONTENT>`).

### Example Script: ExampleMenu.sh
Here is a minimal example of a menu script:
```bash
# ExampleMenu.sh
list_ExampleMenu() {
  echo -e "ExampleMenu:Option1\nExampleMenu:Option2"
}

run_ExampleMenu() {
  case "$1" in
    Option1)
      echo "Performing action for Option1"
      ;;
    Option2)
      echo "Performing action for Option2"
      ;;
    *)
      echo "Invalid option"
      ;;
  esac
}
```

## Installation and Updates
The Makefile in this repository is responsible for:
- Installing the system-wide dependencies and required components.
- Keeping the repository scripts up-to-date.

### Installation
To install the application:
```bash
make install
```

### Update
To update the scripts:
```bash
make update
```

## Configuration
User-specific settings are stored in:
```bash
$HOME/.config/L.sh/settings.sh
```

### Known Variables
- `$MENU_DIR`: This variable defines the directory containing menu scripts.
- `$MENU_BACKEND`: Backend program for interactive menu display.
- `$PROMPT`: Custom text prompt displayed in the menu listing.

## How It Works
1. The script pulls menu definitions from `$MENU_DIR`.
2. Filters are applied if input arguments (`$@`) are passed.
3. By using GNU parallel, it sources each menu script in context and executes `list_X`.
4. The selected element is handled by invoking the `run_X` function.

## Contribution
Feel free to create and customize your own menus to extend the functionality. Be sure to adhere to the structure for consistency.
