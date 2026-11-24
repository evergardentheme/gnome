#!/usr/bin/env bash

#
# Create a sort of environment that works well for working on this project.
#
# To use create a `normal-env` directory in the gtk3 and 4 config dirs.
# Put your `gtk.css` into it, this script will switch between the normal one
# and a clean one that only imports `evergarden.css`
#

action="$1"
g4="$HOME/.config/gtk-4.0"
g3="$HOME/.config/gtk-3.0"

if [[ "$action" == "set" ]]; then
	echo "@import 'evergarden.css';" > "$g4/gtk.css"
	echo "@import 'evergarden.css';" > "$g3/gtk.css"
else
	cp "$g4/normal-env/gtk.css" "$g4/gtk.css"
	cp "$g3/normal-env/gtk.css" "$g3/gtk.css"
	rm -f "$g4/evergarden.css" "$g3/evergarden.css"
fi

