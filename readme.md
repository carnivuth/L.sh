# L.sh

Handy script to manage sets of elements

## Installation

Clone the repository and run the make install target

```bash
git clone https://github.com/carnivuth/L.sh
cd L.sh
sudo make deps
make install
```

## Concept

The project concept revolves around a simple assumption: every element inside a system can be seen as a specific instance of a type, and each type as a predefined action that can be executed on his elements, so the user workflow is the following

```mermaid
flowchart LR
A[display list of elements]
B[chose element]
C[do something with the chosen element]
A --> B --> C
```

The advantage in a similar approach is that there is an **homogeneous way** to access most common operations that a user does with a desktop environment

## Usage

`L.sh` follows a domain model where the menu items are called `elements` that are defined by a `type` which indicates how elements has to be retrieved from the system and what the system has to do with the selected `element`

```mermaid
flowchart TD
A[element]
B{type}
C[elements retrival]
D[what to do with element]
A -- has --> B -- defines --> C & D
```

So to run it pass the list of types that has to be listed

```bash
# list only apps and sites
L.sh app site

# list only Bluetooth devices
L.sh btdevice

# list all
L.sh
```

The elements type are defined as files in the `$HOME/.local/lib/menus/` directory as follows

>`$HOME/.local/lib/menus/type.sh`
```bash
#!/bin/bash
source "$HOME/.config/scripts/settings.sh"

# this function  must print the elements to select from in the format type:element, to add type use sed 's/^/type:/g'
list_type(){ }

# this function is invoked when the element is selected with it as first argument:
# run_type SELECTED_ELEMENT
run_type(){ }
```

### Implemented types

The repository contains a set of already implemented type:

- `app` launch exec binaries of `.desktop` files
- `btdevice` connect to bluetooth devices
- `clipboard` get content from the clipboard history
- `file` open files
- `ghpage` open github pages site of a given repository
- `ghrepo` open github repository page
- `network` connect to wifi networks
- `site` open a firefox tab in a given site
- `s` open sites
- `system` power management options
- `track` play tracks from subsonic server
- `album` play albums from subsonic server
- `genre` play specific genre tracks from subsonic server
- `playlist` play playlist from subsonic server
- `ipackage` install package with pacman
- `rpackage` remove packages with pacman

#### Github menus configuration

To use github menus correctly you must login to `github-cli`

```bash
gh auth login
```

#### Configure subsonic menus

Export this variable in the configuration file:

```bash
SUBSONIC_USERNAME=your username
SUBSONIC_PASSWORD= your password
SUBSONIC_API_ENDPOINT="your server"/rest
```

#### Adding sites to the `site` type

The `site` type load the sytes to display from a file in the filesystem at the following paths

- `~/.local/lib/sites.json` this is a default under version control that **should NOT be edited** and should be used as reference instead
- `~/.local/lib/sites.json.d` this is a directory for extra `sites.json` files that are installation specific

So in order to add a site do as follows

> inside `$HOME/.local/lib/sites.json.d/mysites.json`
```json
[
  { "site": "my-site","link": "https://mysite.com"}
]
```

Where:

- `site` field is the name displayed inside the menu
- `link` field is the site url to open with firefox

### Add custom types in menus

To add custom types create a file in the `$HOME/.local/lib/menus` directory following the structure above

### Runtime

The menu is structured as follows, the [L script](../bin/L.sh) load sources based on filters given as parameters an get data from each sources in parallel, then it prints the menu and run the action specified by the item type

```mermaid
sequenceDiagram
participant L
L ->> L: source all scripts in lib/menus based on filters
L ->> L: print menu
L ->> L: execute run_<type> function of the selected item type
```
