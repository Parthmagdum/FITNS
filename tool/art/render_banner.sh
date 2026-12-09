#!/usr/bin/env bash
# Renders branding/fitns_banner.svg to branding/fitns_banner.png (1600 px wide) with
# headless Chrome, so the README shows it the same everywhere.
set -e
cd "$(dirname "$0")/../.."
chrome="/c/Program Files/Google/Chrome/Application/chrome.exe"
src="$(cygpath -w "$PWD/branding/fitns_banner.svg")"
out="$(cygpath -w "$PWD/branding/fitns_banner.png")"
"$chrome" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=2 \
  --default-background-color=00000000 --window-size=1280,400 --screenshot="$out" "file:///${src//\\//}" >/dev/null 2>&1
# 2x, then down to 1600 px: sharp, and light enough for the README.
python -c "from PIL import Image; p=r'$out'; Image.open(p).convert('RGBA').resize((1600, 500), Image.LANCZOS).save(p, optimize=True)"
echo "$out"
