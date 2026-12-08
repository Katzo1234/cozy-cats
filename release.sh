#!/bin/sh
# Run this before publishing a new version: it stamps a new version number into
# index.html and sw.js so installed copies of the game pick up the update.
set -e
cd "$(dirname "$0")"
V="$(date +%Y.%m.%d-%H%M)"
sed -i.bak "s/^const APP_VERSION='[^']*';/const APP_VERSION='$V';/" index.html
sed -i.bak "s/^const VERSION = '[^']*';/const VERSION = '$V';/" sw.js
rm -f index.html.bak sw.js.bak
echo "version $V"
