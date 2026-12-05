#!/bin/sh
# Rigenera i PNG di assets/ dai sorgenti SVG con Chrome headless e ImageMagick.
# Uso (dalla radice del repo): sh assets/src/render.sh
# Servono Google Chrome e `magick`; per i testi serve il font Geist installato.
set -eu
cd "$(dirname "$0")"
CHROME=${CHROME:-"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

render() { # render file.svg out.png larghezza altezza
  printf '<!doctype html><style>html,body{margin:0;background:transparent}img{display:block}</style><img src="file://%s/%s" width="%s" height="%s">' \
    "$PWD" "$1" "$3" "$4" > "$tmp/page.html"
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --default-background-color=00000000 \
    --force-device-scale-factor=1 --window-size="$3,$4" --screenshot="$2" "file://$tmp/page.html" >/dev/null 2>&1
}

render icon.svg "$tmp/icon.png" 512 512
render icon-light.svg "$tmp/icon-light.png" 512 512
cp "$tmp/icon.png" ../icon-512.png
cp "$tmp/icon-light.png" ../icon-light-512.png
magick "$tmp/icon.png" -resize 256x256 ../icon.png
# Copertina e banner si aprono come pagina (non come <img>) per caricare lo screenshot.
page() { # page file.svg out.png larghezza altezza
  "$CHROME" --headless=new --disable-gpu --hide-scrollbars --force-device-scale-factor=1 \
    --window-size="$3,$4" --screenshot="$PWD/$2" "file://$PWD/$1" >/dev/null 2>&1
}
page cover.svg ../cover.png 1600 1000
page banner.svg ../banner.png 1280 640
for f in ../icon.png ../icon-512.png ../icon-light-512.png ../banner.png ../cover.png; do
  magick "$f" -strip "$f"
done
echo "PNG aggiornati in assets/"
