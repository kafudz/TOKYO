#!/usr/bin/env sh
# Install NASA Deep Space Dark into a user or system theme directory.
set -eu

src_root=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
theme="$src_root/NASA-Deep-Space-Dark"

if [ ! -d "$theme" ]; then
    echo "install.sh: missing $theme" >&2
    exit 1
fi

case "${1:---user}" in
    --user)   dest="${XDG_DATA_HOME:-$HOME/.local/share}/themes" ;;
    --system) dest="${DESTDIR:-}/usr/share/themes" ;;
    *) echo "usage: $0 [--user|--system]" >&2; exit 2 ;;
esac

mkdir -p "$dest"
cp -R "$theme" "$dest/"
echo "Installed $dest/NASA-Deep-Space-Dark"
