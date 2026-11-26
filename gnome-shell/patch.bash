#!/usr/bin/env bash

arg="$1"
old_path="$PWD"
OLD_THEME="../theme"
TMP_DIR="tmp"
GNOME_SHELL_GIT="https://gitlab.gnome.org/GNOME/gnome-shell.git"
GNOME_SHELL_LOCAL="gnome-shell.unedit"
GNOME_SHELL_DIR="gnome-shell"

THEME_PATH_GIT="$GNOME_SHELL_DIR/data/theme"
PRE="$THEME_PATH_GIT"
RM_FILES=(
	"$PRE/README.md"
	"$PRE/calendar-today.svg"
	"$PRE/calendar-today-light.svg"
	"$PRE/dash-placeholder.svg"
	"$PRE/gnome-shell-dark.scss"
	"$PRE/gnome-shell-high-contrast.scss"
	"$PRE/gnome-shell-light.scss"
	"$PRE/gnome-shell-start.svg"
	"$PRE/meson.build"
	"$PRE/running-indicator.svg"
	"$PRE/workspace-placeholder.svg"
	"$PRE/gnome-shell-sass/NEWS"
	"$PRE/gnome-shell-sass/README.md"
	"$PRE/gnome-shell-sass/_high-contrast-colors.scss"
	"$PRE/gnome-shell-sass/gnome-shell-sass.doap"
)

PATCH_FILES=(
	"../patch/_colors.scss"
	"../patch/_default-colors.scss"
	"../patch/gnome-shell.scss"
)
PATCH_FILES_DEST=(
	"$PRE/gnome-shell-sass/"
	"$PRE/gnome-shell-sass/"
	"$PRE/"
)
FIX_ACCENT_FILES=(
	"$PRE/gnome-shell-sass/_common.scss"
	"$PRE/gnome-shell-sass/_drawing.scss"
	"$PRE/gnome-shell-sass/widgets"/*
)

function _note() {
	echo -e "\033[1;32mPATCH:\033[0m $@"
}

mkdir -p "$TMP_DIR"
cd "$TMP_DIR"

_note "getting repo"
rm -rf "gnome-shell"
# using local is mainly for development when you have to run patch multiple times
# so as to not spam the server and also speed up the process
if [[ "$arg" == "local" ]]; then
	if [[ -d "$GNOME_SHELL_LOCAL" ]]; then
		_note "using local repo $TMP_DIR/$GNOME_SHELL_LOCAL"
		cp -r "$GNOME_SHELL_LOCAL" "$GNOME_SHELL_DIR"
	else
		_note "local repo does not exist, cloning"
		git clone "$GNOME_SHELL_GIT"
		cp -r "$GNOME_SHELL_DIR" "$GNOME_SHELL_LOCAL"
	fi
else
	git clone "$GNOME_SHELL_GIT"
fi

_note "removing unedded files"
rm ${RM_FILES[@]}

_note "copying patched files"
for i in $(seq 0 $((${#PATCH_FILES[@]} - 1))); do
	cp "${PATCH_FILES[$i]}" "${PATCH_FILES_DEST[$i]}"
done

ACCENT_BG="-st-accent-color"
ACCENT_FG="-st-accent-fg-color"
ACCENT_BG_FIX="\$accent_color"
ACCENT_FG_FIX="\$accent_fg_color"
for file in ${FIX_ACCENT_FILES[@]}; do
	_note "fixing accents: $file"
	sed -i \
		-e "s/$ACCENT_BG/$ACCENT_BG_FIX/g" \
		-e "s/$ACCENT_FG/$ACCENT_FG_FIX/g" \
			"$file"
done

_note "removing old patch"
rm -rf "$OLD_THEME"
_note "copying new patch"
cp -r "$THEME_PATH_GIT" "$OLD_THEME"

cd "$old_path"

