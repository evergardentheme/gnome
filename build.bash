#!/usr/bin/env bash

SASS="sass --no-source-map"
SASSC="sassc -a"

BUILD_DIR="build"
VARIANTS=(
	"spring"
	"summer"
	"fall"
	"winter"
)

ADW_BUILD_DIR="libadwaita"
ADW_DIR="libadw"
ADW_NAME="evergarden.css"

ADW3_BUILD_DIR="adw-gtk3"
ADW3_DIR="adw3"
ADW3_NAME="evergarden.css"

GS_BUILD_DIR="gnome-shell"
GS_DIR="gnome-shell"
GS_NAME="gnome-shell.css"
GS_PAD_OSD="$GS_BUILD_DIR/theme/pad-osd.css"

if [[ "$1" == "clean" ]]; then
	rm -rf "$BUILD_DIR"
	exit 0
fi

function _build() {
	sass="$SASS"
	if [[ "$3" == "sassc" ]]; then
		sass="$SASSC"
	fi
	echo -e "\033[1;32mBUILDING:\033[0m $1\t->  $2"
	${sass} "$1" "$2"
}

function _build_index() {
	name="$1"
	path="$2"
	echo "\
[Desktop Entry]
Type=X-GNOME-Metatheme
Name=$name
Comment=$name Gnome shell themes
Encoding=UTF-8

[X-GNOME-Metatheme]
GtkTheme=$name
MetacityTheme=$name
IconTheme=Adwaita
CursorTheme=Adwaita
ButtonLayout=close,minimize,maximize:menu
" > "$path/index.theme"
}

for var in ${VARIANTS[@]}; do
	var_sass="v_$var.scss"
	
	var_dir="$BUILD_DIR/$var"
	mkdir -p "$BUILD_DIR/$var"

	# libadwaita
	adw_build="$var_dir/$ADW_BUILD_DIR"
	mkdir -p "$adw_build"
	_build "$ADW_DIR/$var_sass" "$adw_build/$ADW_NAME"

	# adw-gtk3
	adw3_build="$var_dir/$ADW3_BUILD_DIR"
	mkdir -p "$adw3_build"
	_build "$ADW3_DIR/$var_sass" "$adw3_build/$ADW3_NAME"

	# gnome-shell
	sub="gnome-shell"
	gs_build="$var_dir/$GS_BUILD_DIR"
	mkdir -p "$gs_build/$sub"
	_build "$GS_DIR/$var_sass" "$gs_build/$sub/$GS_NAME" "sassc"
	_build_index "Evergarden $var" "$gs_build"
	cp "$GS_PAD_OSD" "$gs_build/$sub/"
done

