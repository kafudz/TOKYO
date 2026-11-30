#!/usr/bin/env sh
# Install Tokyo Night GTK themes into a user or system theme directory.
set -eu

src_root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
themes="Tokyo-Night Tokyo-Night-Day"

for theme in $themes; do
    if [ ! -d "$src_root/$theme" ]; then
        echo "install.sh: missing $src_root/$theme" >&2
        exit 1
    fi
done

case "${1:---user}" in
    --user)   dest="${XDG_DATA_HOME:-$HOME/.local/share}/themes" ;;
    --system) dest="${DESTDIR:-}/usr/share/themes" ;;
    *) echo "usage: $0 [--user|--system]" >&2; exit 2 ;;
esac

mkdir -p "$dest"
for theme in $themes; do
    cp -R "$src_root/$theme" "$dest/"
    echo "Installed $dest/$theme"
done
