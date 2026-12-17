#!/bin/sh
# Generates every raster asset from the SVG sources in src/.
# Needs: google-chrome (or chromium) for rendering, ImageMagick 7 (magick) for ICO/WebP.
set -eu
cd "$(dirname "$0")"
SRC="$PWD/src"
OUT="$PWD/build"
CHROME="${CHROME:-$(command -v google-chrome || command -v chromium || command -v chromium-browser)}"

rm -rf "$OUT"
mkdir -p "$OUT/web"

# render SVG W H OUT.png: draw an SVG at an exact pixel size, transparent background
render() {
	url="file://$SRC/render.html#$(python3 -c 'import urllib.parse,sys;print(urllib.parse.quote(sys.argv[1]))' "file://$SRC/$1")"
	"$CHROME" --headless=new --disable-gpu --hide-scrollbars --default-background-color=00000000 \
		--window-size="$2,$3" --screenshot="$4" "$url" >/dev/null 2>&1
}

# Icon theme: symbol for small sizes, full logo from 48 px up
for s in 16 22 24 32 48 64 128 256 512; do
	d="$OUT/icons/hicolor/${s}x${s}/apps"
	mkdir -p "$d"
	if [ "$s" -le 32 ]; then src=symbol.svg; else src=logo.svg; fi
	render "$src" "$s" "$s" "$d/gooseberry.png"
done
mkdir -p "$OUT/icons/hicolor/scalable/apps" "$OUT/icons/hicolor/symbolic/apps"
cp "$SRC/logo.svg" "$OUT/icons/hicolor/scalable/apps/gooseberry.svg"
cp "$SRC/logo-mono.svg" "$OUT/icons/hicolor/symbolic/apps/gooseberry-symbolic.svg"

# Web
W="$OUT/web"
cp "$SRC/logo.svg" "$W/logo.svg"
cp "$SRC/symbol.svg" "$W/favicon.svg"
render symbol.svg 16 16 "$W/f16.png"
render symbol.svg 32 32 "$W/f32.png"
render logo.svg 48 48 "$W/f48.png"
magick "$W/f16.png" "$W/f32.png" "$W/f48.png" "$W/favicon.ico"
rm -f "$W"/f16.png "$W"/f32.png "$W"/f48.png
render logo.svg 192 192 "$W/icon-192.png"
render logo.svg 512 512 "$W/icon-512.png"
# Apple touch icon: no transparency, logo on paper with margin
render logo.svg 140 140 "$W/t.png"
magick -size 180x180 xc:'#f7f9f6' "$W/t.png" -gravity center -composite "$W/apple-touch-icon.png"
rm -f "$W/t.png"
# Social card 1200x630 (rendered from HTML: needs Cantarell installed)
"$CHROME" --headless=new --disable-gpu --hide-scrollbars --window-size=1200,630 \
	--screenshot="$W/social.png" "file://$SRC/social.html" >/dev/null 2>&1
magick "$W/social.png" -quality 88 "$W/social.webp"

# Wallpapers: light and dark, 16:9, rendered once at 4K, then scaled. The
# desktop scales them to cover any screen (16:10, 4:3, 21:9 crop the
# sides or the top). The OS ships the 2560x1440 ones: sharp up to
# 1440p and 2560x1600 laptops, 4 times less memory to decode than 4K.
mkdir -p "$OUT/wallpapers"
for v in light dark; do
	render "wallpaper-$v.svg" 3840 2160 "$OUT/wallpapers/wp.png"
	magick "$OUT/wallpapers/wp.png" -quality 92 "$OUT/wallpapers/gooseberry-$v-3840x2160.jpg"
	magick "$OUT/wallpapers/wp.png" -resize 2560x1440 -quality 90 "$OUT/wallpapers/gooseberry-$v-2560x1440.jpg"
	magick "$OUT/wallpapers/wp.png" -resize 1920x1080 -quality 92 "$OUT/wallpapers/gooseberry-$v-1920x1080.jpg"
	magick "$OUT/wallpapers/wp.png" -resize 1920x1080 -quality 82 "$W/wallpaper-$v.webp"
	rm -f "$OUT/wallpapers/wp.png"
done

# Plymouth boot splash (theme "gooseberry"): logo and password dialog parts.
# Plymouth scales nothing at 1x, so the logo is rendered at its display size.
P="$OUT/plymouth"
mkdir -p "$P"
render logo.svg 128 128 "$P/watermark.png"
for f in entry bullet lock box; do
	sz=$(sed -n 's/.*width="\([0-9]*\)" height="\([0-9]*\)".*/\1 \2/p' "$SRC/plymouth/$f.svg" | head -1)
	render "plymouth/$f.svg" ${sz% *} ${sz#* } "$P/$f.png"
done

echo "Assets written to $OUT"
find "$OUT" -type f | sort
