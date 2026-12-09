#!/bin/sh
# Fetch the official source XML (Justice Canada laws-lois-xml) into
# src-data/laws-lois-xml, the generator's default --src. src-data/ is
# gitignored: the source is public and large, so it is fetched, never
# committed. Safe to re-run; an existing clone is pulled instead.
set -eu
cd "$(dirname "$0")/.."
DEST="src-data/laws-lois-xml"
if [ -d "$DEST/.git" ]; then
  echo "updating $DEST"
  git -C "$DEST" pull --ff-only
else
  mkdir -p src-data
  echo "cloning https://github.com/justicecanada/laws-lois-xml into $DEST"
  git clone --depth 1 https://github.com/justicecanada/laws-lois-xml "$DEST"
fi
echo "source ready: $DEST"
