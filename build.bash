#!/usr/bin/env bash

SASS="sass --no-source-map"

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

if [[ "$1" == "clean" ]]; then
	rm -rf "$BUILD_DIR"
	exit 0
fi

function _build() {
	echo -e "\033[1;32mBUILDING:\033[0m $1\t->  $2"
	${SASS} "$1" "$2"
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
done

