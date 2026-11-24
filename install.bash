#!/usr/bin/env bash

ADW_INSTALL_DIR="$HOME/.config/gtk-4.0"
ADW3_INSTALL_DIR="$HOME/.config/gtk-3.0"

v="$1"
t="$2"
variant=""

# --

function _install_note() {
	echo -e "\033[1mInstalling:\033[0m $@"
}

function _error() {
	echo -e "\033[1;31mError:\033[0m $@"
	exit 1
}

function _warning() {
	echo -e "\033[1;33mWarning:\033[0m $@"
}

function _usage() {
	b="\033[1m"
	r="\033[0m"
	echo -e "${b}usage:${r} ./install.bash variant-name [type (all)]"

	echo -e "\n${b}variants:${r}"
	echo -e "\tspring"
	echo -e "\tsummer"
	echo -e "\tfall"
	echo -e "\twinter"
	
	echo -e "\n${b}types:${r}"
	echo -e "\tlibadwaita"
	echo -e "\tadw-gtk3"
}

if [[ "$v" == "-h" ]] || [[ "$v" == "--help" ]]; then
	_usage
	exit 0
fi

./build.bash
echo ""

# -- get variant

if [[ "$v" == "spring" ]]; then
	variant="spring";
elif [[ "$v" == "summer" ]]; then
	variant="summer";
elif [[ "$v" == "fall" ]]; then
	variant="fall"
elif [[ "$v" == "winter"  ]]; then
	variant="winter"
else
	_error "invalid variant '$v'"
fi

# -- get type

type="all"
if [[ "$t" == "libadwaita" ]]; then
	type="libadw"
elif [[ "$t" == "adw-gtk3" ]]; then
	type="adw-gtk3"
elif [[ ! -z "$t" ]]; then
	_error "invalid type '$t'"
fi

# -- get editor

edit="$EDITOR"
if [[ -z "$edit" ]]; then
	_warning "env var 'EDITOR' is not defined, defaulting to 'vi'"
	edit="vi"
fi

# -------------------

function _gtk_install() {
	type="$2"
	_install_note "$type"

	install_dir="$1"
	gtk_file="$install_dir/gtk.css"
	cp "build/$variant/$type/evergarden.css" "$install_dir"

	a=""
	if [[ -f "$gtk_file" ]]; then
		_warning "gtk.css exists, overwriting is not recomended! [y(overwrite)/e(edit)/*(do nothing)] "
		read a
	fi

	if [[ "$a" == "y" ]] || [[ ! -f "$gtk_file" ]]; then
		echo "@import 'evergarden.css';" > $gtk_file
	elif [[ "$a" == "e" ]]; then
		$edit $gtk_file
	fi
}

case "$type" in
	"all")
		_gtk_install "$ADW_INSTALL_DIR" "libadwaita"
		_gtk_install "$ADW3_INSTALL_DIR" "adw-gtk3"
	;;
	"libadwaita")
		_gtk_install "$ADW_INSTALL_DIR" "libadwaita"
	;;
	"adw-gtk3")
		_gtk_install "$ADW3_INSTALL_DIR" "adw-gtk3"
	;;
esac

