#!/bin/sh
# Puts the program from mioglobin.tar.gz into ~/.local, or wherever PREFIX says, beside whatever other browsers are there: install.sh [ARCHIVE]. Without an archive it gets the newest release.
set -eu
to=${PREFIX:-$HOME/.local} archive=${1:-}
new=$(mktemp -d)
trap 'rm -rf "$new"' EXIT
if [ -z "$archive" ]; then
    gh release download -R Aleinto97/mioglobin -p mioglobin.tar.gz -D "$new"
    archive=$new/mioglobin.tar.gz
fi
tar -xzf "$archive" -C "$new"
version=$("$new/bin/mio" --version)
mkdir -p "$to/bin"
# The one before stays for whoever wants to go back. A browser that is running keeps the file that it was started from.
[ ! -e "$to/bin/mio" ] || cp -p "$to/bin/mio" "$to/bin/mio.before"
mv -f "$new/bin/mio" "$to/bin/"
cp -R "$new/share" "$to/"
# Desktops don't show a program that they can't find, and few have this folder in the PATH that they were started with.
sed -i "s|^Exec=mio|Exec=$to/bin/mio|" "$to/share/applications/mioglobin.desktop"
! command -v update-desktop-database > /dev/null || update-desktop-database -q "$to/share/applications" || true
echo "$version is in $to/bin."
