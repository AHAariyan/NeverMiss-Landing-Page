#!/bin/sh
# Rename the app everywhere on this site: ./rename.sh "New Name"
# The current name is read from config.js (the one place it is set).
# Afterwards, re-render assets/og.png from tools/og.html (see README).
set -e
cd "$(dirname "$0")"
NEW="$1"
[ -n "$NEW" ] || { echo 'Usage: ./rename.sh "New Name"'; exit 1; }
OLD=$(sed -n 's/^ *name: "\(.*\)",*$/\1/p' config.js)
[ -n "$OLD" ] || { echo "Could not read the current name from config.js"; exit 1; }
for f in index.html config.js tools/og.html README.md; do
  OLD="$OLD" NEW="$NEW" perl -pi -e 's/\Q$ENV{OLD}\E/$ENV{NEW}/g' "$f"
done
echo "Renamed \"$OLD\" to \"$NEW\". Now re-render assets/og.png (README) and commit."
