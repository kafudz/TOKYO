# NASA Deep Space Dark

A compact, asset-free dark theme for **GTK 2, GTK 3 and GTK 4**, inspired by
NASA mission-control displays: deep navy surfaces, a blue primary accent and
cyan telemetry highlights.

## Install

```sh
./install.sh                   # installs to ~/.local/share/themes (or $XDG_DATA_HOME/themes)
./install.sh --system          # installs to /usr/share/themes (needs write access)
DESTDIR=/tmp/pkg ./install.sh --system   # staged install for packaging
```

Manual install: copy the `NASA-Deep-Space-Dark/` directory into
`~/.themes`, `~/.local/share/themes` or `/usr/share/themes`.

Then select **NASA Deep Space Dark** in GNOME Tweaks, or run:

```sh
gsettings set org.gnome.desktop.interface gtk-theme 'NASA-Deep-Space-Dark'
```

Log out and back in (or restart the application) for GTK 2 apps to pick it up.

### Arch Linux

The bundled `PKGBUILD` builds `nasa-deep-space-dark-git` from the git source:

```sh
makepkg -si
makepkg --printsrcinfo > .SRCINFO   # when preparing an AUR submission
```

It installs the theme to `/usr/share/themes/NASA-Deep-Space-Dark`.

## Layout

```
NASA-Deep-Space-Dark/
├── index.theme        metatheme metadata
├── gtk-2.0/gtkrc      symbolic-color GTK 2 styles
├── gtk-3.0/gtk.css    main GTK 3 stylesheet
├── gtk-3.0/gtk-dark.css
├── gtk-4.0/gtk.css    main GTK 4 stylesheet
└── gtk-4.0/gtk-dark.css
```

The theme is dark by design, so `gtk-dark.css` imports the same stylesheet as
`gtk.css`; both variants are therefore identical and always tested together.

## Palette

| Role | Color |
| --- | --- |
| Window / deep space | `#0B1120` |
| Surface | `#111827` |
| Raised / hover | `#1B2637` |
| Border | `#24334C` |
| Primary text | `#E8F0FE` |
| Secondary text | `#9AAAC5` |
| Primary accent | `#0B3D91` |
| Signal / focus | `#00D4FF` |
| Warning / error / success | `#FFB800` / `#FC3D21` / `#3DDC97` |

## Coverage

Windows and client-side decorations, header bars, buttons (flat, suggested,
destructive, circular), entries and spin buttons, text views, lists and
sidebars, notebook tabs, scales, switches, check and radio buttons, progress
and level bars, menus and popovers, tooltips, scrollbars, frames, paned
separators, status bars, links and semantic colors, plus disabled, selected,
hover and backdrop states.

No images, icon assets, GTK engines or build steps are required. Window
decorations are drawn by the window manager; no `metacity-1` theme is shipped.
