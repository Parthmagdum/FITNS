#!/bin/sh
# Puts the site together in build/site, ready to look at or publish: the
# pages, plus the app's own exercise photos. Vercel runs this too (see
# vercel.json); it needs nothing installed.
#
#   sh website/build.sh && python3 -m http.server -d build/site
set -e
cd "$(dirname "$0")/.."
rm -rf build/site
mkdir -p build/site/photos
cp -R website/. build/site
rm -rf build/site/src build/site/README.md build/site/build.sh
cp assets/exercises/*.webp build/site/photos
