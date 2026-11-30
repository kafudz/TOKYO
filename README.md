# Tokyo Night GTK Themes

Compact, asset-free GTK **2**, **3** and **4** themes based on the
[Tokyo Night](https://github.com/folke/tokyonight.nvim) palettes:

- **Tokyo Night** — dark: blue-violet surfaces, bright blue/cyan accents.
- **Tokyo Night Day** — light: blue-gray surfaces, saturated blue/teal accents.

Both themes use the same compact widget geometry: 5–6px radii, tight padding,
focus rings only on focus, and no images, engines, icon assets or build steps.

## Install

```sh
./install.sh                   # installs to ~/.local/share/themes (or $XDG_DATA_HOME/themes)
./install.sh --system          # installs to /usr/share/themes (needs write access)
DESTDIR=/tmp/pkg ./install.sh --system   # staged install for packaging
```

Manual install: copy **both** `Tokyo-Night/` and `Tokyo-Night-Day/` into
`~/.themes`, `~/.local/share/themes` or `/usr/share/themes`.

Then select the theme in GNOME Tweaks, or run:

```sh
gsettings set org.gnome.desktop.interface gtk-theme 'Tokyo-Night'
# or
gsettings set org.gnome.desktop.interface gtk-theme 'Tokyo-Night-Day'
```

Log out and back in (or restart the application) for GTK 2 apps to pick it up.

### Arch Linux

The bundled `PKGBUILD` builds `tokyo-night-gtk-git` from the git source and
installs both variants:

```sh
makepkg -si
makepkg --printsrcinfo > .SRCINFO   # when preparing an AUR submission
```

It installs the themes to `/usr/share/themes/Tokyo-Night` and
`/usr/share/themes/Tokyo-Night-Day`.

## Layout

```
Tokyo-Night/
├── index.theme        metatheme metadata
├── gtk-2.0/gtkrc      symbolic-color GTK 2 styles
├── gtk-3.0/gtk.css    main GTK 3 stylesheet
├── gtk-3.0/gtk-dark.css
├── gtk-4.0/gtk.css    main GTK 4 stylesheet
└── gtk-4.0/gtk-dark.css

Tokyo-Night-Day/       same six-file layout
```

Each variant is self-contained, so `gtk-dark.css` imports the same stylesheet
as `gtk.css`: Tokyo Night is always dark and Tokyo Night Day is always light.

## Palettes

| Role | Tokyo Night | Tokyo Night Day |
| --- | --- | --- |
| Window / base | `#1A1B26` | `#E1E2E7` |
| Sidebar / header | `#24283B` | `#D0D5E3` |
| Raised / hover | `#292E42` | `#F0F0F5` |
| Border | `#3B4261` | `#A8AECB` |
| Primary text | `#C0CAF5` | `#3760BF` |
| Secondary text | `#A9B1D6` | `#6172B0` |
| Primary accent | `#7AA2F7` | `#2E7DE9` |
| Focus / link | `#7DCFFF` | `#007197` |
| Magenta accent | `#BB9AF7` | `#9854F1` |
| Warning / error / success | `#E0AF68` / `#F7768E` / `#9ECE6A` | `#8C6C3E` / `#F52A65` / `#587539` |

Colors follow `folke/tokyonight.nvim` (MIT); the GTK styling here is an
independent adaptation and is not affiliated with the upstream project.

## Coverage

Windows and client-side decorations, header bars, buttons (flat, suggested,
destructive, circular), entries and spin buttons, text views, lists and
sidebars, notebook tabs, scales, switches, check and radio buttons, progress
and level bars, menus and popovers, tooltips, scrollbars, frames, paned
separators, status bars, links and semantic colors, plus disabled, selected,
hover and backdrop states.

Window decorations are drawn by the window manager; no `metacity-1` theme is
shipped. Upstream still has no `LICENSE` file, so choose one before publishing
this repository as a standalone project.
