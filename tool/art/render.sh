#!/usr/bin/env bash
# Renders tool/art/<name>.svg to assets/art/<name>.png with headless Chrome:
#   bash tool/art/render.sh fighter 600 760
set -e
cd "$(dirname "$0")/../.."
name=$1; w=$2; h=$3; scale=${4:-1}
mkdir -p assets/art
chrome="/c/Program Files/Google/Chrome/Application/chrome.exe"
src="$(cygpath -w "$PWD/tool/art/$name.svg")"
out="$(cygpath -w "$PWD/assets/art/$name.png")"
html="$(cygpath -w "$TEMP")\art_$name.html"
printf '<html><body style="margin:0;background:transparent"><img src="file:///%s" style="width:%spx;height:%spx;display:block"></body></html>' "${src//\//}" "$w" "$h" > "$(cygpath -u "$html")"
"$chrome" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=$scale \
  --default-background-color=00000000 --window-size=$w,$h --screenshot="$out" "file:///${html//\//}" >/dev/null 2>&1
echo "$out"
