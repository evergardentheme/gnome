<h3 align="center">
  <img src="https://codeberg.org/evergarden/.profile/raw/branch/main/assets/logo-circle.png" width="100" alt="Logo"/><br/>
  Evergarden for <a href="https://www.gnome.org">Gnome</a>
</h3>

<p align="center">
  <a href="https://codeberg.org/evergarden/gnome/stars">
    <img src="https://img.shields.io/gitea/stars/evergarden/gnome?gitea_url=https%3A%2F%2Fcodeberg.org&style=for-the-badge&colorA=2B3337&colorB=F5D098">
  </a>
  <a href="https://codeberg.org/evergarden/gnome/issues">
    <img src="https://img.shields.io/gitea/issues/open/evergarden/gnome?gitea_url=https%3A%2F%2Fcodeberg.org&style=for-the-badge&colorA=2B3337&colorB=F7A182">
  </a>
  <a href="https://codeberg.org/evergarden/gnome/activity/contributors">
    <img src="https://img.shields.io/github/contributors/evergardentheme/gnome?style=for-the-badge&colorA=2B3337&colorB=B3E6DB">
  </a>
</p>

<p align="center">
  <img src="assets/previews/preview.webp"/>
</p>

### Previews

<details>
  <summary>Winter</summary>
  <img src="assets/previews/winter.webp"/>
</details>
<details>
  <summary>Fall</summary>
  <img src="assets/previews/fall.webp"/>
</details>
<details>
  <summary>Spring</summary>
  <img src="assets/previews/spring.webp"/>
</details>
<details>
  <summary>Summer</summary>
  <img src="assets/previews/summer.webp"/>
</details>
<details>
  <summary>Summer + Spring</summary>
  <img src="assets/previews/summer-spring.webp"/>
</details>

> [!TIP]
> For light mode, we recommend combining Summer with Spring for the Gnome Shell, because it is
> meant to be dark by default. Summer Shell might have some minor issues.

### Compatibility

This styling is compatible with [Libadwaita](https://gnome.pages.gitlab.gnome.org/libadwaita),
[adw-gtk3](https://github.com/lassekongo83/adw-gtk3), and the Gnome Shell.

### Usage

1. Make sure you have the following dependencies:
   - bash
   - dart-sass
   - adw-gtk3 (for GTK3 support)
   - sassc (for Gnome Shell code)
2. Build and install the themes
   ```bash
   ./build.bash
   ./install.bash # build and install automatically, run with `-h` for usage
   ```
3. Optionally enable Flatpak support
   ```bash
   flatpak --user override --filesystem=xdg-config/gtk-3.0
   flatpak --user override --filesystem=xdg-config/gtk-4.0
   ```

### Development

If you use custom GTK configs, `dev-env.bash` can automatically switch them to ones for working
on this project. See [CONTRIBUTING.md](CONTRIBUTING.md) for details.

### Thanks to <3

- [Midnya](https://git.koi.rip/3spring)
- [Johanes Plenio](https://unsplash.com/photos/forest-heat-by-sunbeam-RwHv7LgeC7s)
  for the preview wallpaper

<hr>

<p align="center">
  <a href="https://codeberg.org/evergarden/gnome/src/LICENSE">
    <img src="https://img.shields.io/static/v1.svg?style=for-the-badge&label=LICENSE&message=GPL-2.0&colorA=2B3337&colorB=AFD9E6"/>
  </a>
</p>
