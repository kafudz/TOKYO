# Maintainer: kafudz <apudmahfud@proton.me>
# Upstream has no LICENSE file; set license appropriately before submitting to the AUR.
pkgname=tokyo-night-gtk-git
pkgver=r4.4c20e65
pkgrel=1
pkgdesc='Compact, asset-free GTK 2/3/4 themes based on Tokyo Night and Tokyo Night Day'
arch=('any')
url='https://github.com/kafudz/NASA-Deep-Space-Dark'
license=('unknown')
makedepends=('git')
optdepends=(
  'gtk2: theme GTK 2 applications'
  'gtk3: theme GTK 3 applications'
  'gtk4: theme GTK 4 applications'
)
provides=('tokyo-night-gtk' 'tokyo-night-day-gtk')
conflicts=('tokyo-night-gtk' 'tokyo-night-day-gtk')
source=("tokyo-night-gtk::git+${url}.git")
sha256sums=('SKIP')

pkgver() {
  cd "$srcdir/tokyo-night-gtk"
  printf 'r%s.%s' "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"
}

package() {
  local repo="$srcdir/tokyo-night-gtk"
  local themes_dir="$pkgdir/usr/share/themes"

  for theme in Tokyo-Night Tokyo-Night-Day; do
    local src="$repo/$theme"
    local dest="$themes_dir/$theme"

    install -Dm644 "$src/index.theme" "$dest/index.theme"
    for file in \
      gtk-2.0/gtkrc \
      gtk-3.0/gtk.css gtk-3.0/gtk-dark.css \
      gtk-4.0/gtk.css gtk-4.0/gtk-dark.css; do
      install -Dm644 "$src/$file" "$dest/$file"
    done
  done
}
