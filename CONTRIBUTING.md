### Development Environment

If you use custom GTK configs, `dev-env.bash` can automatically switch them to ones for working
on this project.

To use it, first create `normal-env` directories in your GTK configs and copy your `gtk.css`
files into them:

```bash
g3="$HOME/.config/gtk-3.0"
g4="$HOME/.config/gtk-4.0"
mkdir "$g3/normal-env" "$g4/normal-env"
cp "$g3/gtk.css" "$g3/normal-env"
cp "$g4/gtk.css" "$g4/normal-env"
```

Now you can run `./dev-env.bash set` to clean your `gtk.css` for development
and `./dev-env.bash` to revert the changes.
