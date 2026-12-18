#!/usr/bin/env bash
# Render QA crops in a NEW directory. Never rewrite the input or add guides to it.
set -euo pipefail
if (( $# != 2 )); then
  echo 'Usage: bash preview.sh ARTWORK NEW_PREVIEW_DIRECTORY' >&2
  exit 2
fi
command -v magick >/dev/null || { echo 'Requires ImageMagick 7 (magick).' >&2; exit 2; }
src=$1
dest=$2
[[ -f $src ]] || { echo 'Input file not found.' >&2; exit 2; }
[[ $src = /* ]] || src="$PWD/$src"
[[ $dest = /* ]] || dest="$PWD/$dest"
# Work on a single frame, even when a source file contains several images.
src="${src}[0]"
read -r w h < <(magick identify -ping -format '%w %h\n' "$src")
err=$(( w * 1878 - h * 2670 ))
if (( w < 16 || h < 16 )); then
  echo 'Image is too small for reliable preview crops.' >&2
  exit 1
fi
if (( 100 * ${err#-} > 2670 * h )); then
  echo "Canvas ${w}x${h} is over 1% off 2670:1878. Reframe without stretching the artwork." >&2
  exit 1
fi
mid=$(( (w + 1) / 2 ))
right=$(( w - mid ))
safe=$(( (w * 48 + 50) / 100 ))
outer=$(( (h * 1398 + 1017) / 2034 ))
inset=$(( (right - outer) / 2 ))
mkdir -- "$dest"
# Drop an ambiguous central column on odd-width previews. No rescaling or filtering.
magick "$src" +repage -crop "${right}x${h}+${mid}+0" +repage -strip "$dest/right-half.png"
magick "$dest/right-half.png" -crop "${outer}x${h}+${inset}+0" +repage -strip "$dest/outside-fit.png"
# A thin strip from just before the reveal limit through the fold, plus context on both sides.
start=$(( w * 38 / 100 ))
magick "$src" +repage -crop "$(( w * 55 / 100 - start ))x${h}+${start}+0" +repage -strip "$dest/transition.png"
printf 'Open: %sx%s | midpoint x=%s | right starts x=%s | keep reveal left of x=%s\n' "$w" "$h" "$(awk -v width="$w" 'BEGIN {print width/2}')" "$mid" "$safe"
printf 'Outside estimate: %sx%s from x=%s. Check visually; this is not an iOS crop guarantee.\n' "$outer" "$h" "$(( mid + inset ))"
if (( w != 2670 || h != 1878 )); then
  echo 'Proportional artwork, not the exact 2670x1878 native canvas.'
fi
