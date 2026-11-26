Evergarden Gnome
================

Evergarden styling for the Gnome desktop.

Compatibility
-------------

- Libadwaita
- Adw-gtk3
- Gnome Shell

---

Building
--------

__Dependencies:__

- dart-sass
- sassc (for gnome shell)
- bash
- adw-gtk3 (for gtk3 support)
 
```
./build.bash # build the themes
./install.bash # build and install themes automatically, run with `-h` for usage
```

---

Developing
----------

If you use custom gtk config you can use `dev-env.bash` to automatically switch out configs.

Create a folder called `normal-env` and copy your `gtk.css` into it.<br>
Like so:
```
g3="$HOME/.config/gtk-3.0"
g4="$HOME/.config/gtk-4.0"
mkdir "$g3/normal-env" "$g4/normal-env"
cp "$g3/gtk.css" "$g3/normal-env"
cp "$g4/gtk.css" "$g4/normal-env"
```

Now you can use `./dev-env.bash set` to clean your gtk.css for development, and run without an arg to set your normal one back.

