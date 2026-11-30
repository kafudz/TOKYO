# Maintainer: kafudz <apudmahfud@proton.me>
# Upstream has no LICENSE file; set license appropriately before submitting to the AUR.
pkgname=nasa-deep-space-dark-git
pkgver=r3.4e60ccf
pkgrel=1
pkgdesc='Compact, asset-free dark GTK 2/3/4 theme inspired by NASA mission control'
arch=('any')
url='https://github.com/kafudz/NASA-Deep-Space-Dark'
license=('unknown')
makedepends=('git')
optdepends=(
  'gtk2: theme GTK 2 applications'
  'gtk3: theme GTK 3 applications'
  'gtk4: theme GTK 4 applications'
)
provides=('nasa-deep-space-dark')
conflicts=('nasa-deep-space-dark')
source=("nasa-deep-space-dark::git+${url}.git")
sha256sums=('SKIP')

pkgver() {
  cd "$srcdir/nasa-deep-space-dark"
  printf 'r%s.%s' "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"
}

package() {
  local src="$srcdir/nasa-deep-space-dark/NASA-Deep-Space-Dark"
  local dest="$pkgdir/usr/share/themes/NASA-Deep-Space-Dark"

  install -Dm644 "$src/index.theme" "$dest/index.theme"
  for file in \
    gtk-2.0/gtkrc \
    gtk-3.0/gtk.css gtk-3.0/gtk-dark.css \
    gtk-4.0/gtk.css gtk-4.0/gtk-dark.css; do
    install -Dm644 "$src/$file" "$dest/$file"
  done
}
