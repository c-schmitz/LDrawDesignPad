#!/bin/bash
# Renders the SVG icons in this directory into the resource file the program
# is linked with: Source/Units/lddpicons.res.
#
# The program has no SVG renderer. It carries every icon as a PNG in several
# sizes, for light and for dark desktop themes, and picks the size that fits
# the interface scale. Run this script after changing an icon or icons.txt.
#
# icons.txt lists the icons in image list order: the line number, counted from
# zero, is the ImageIndex used in the forms.
#
# Needs rsvg-convert (package librsvg2-bin) and lazres (comes with Lazarus).
set -e
cd "$(dirname "$0")"

sizes="16 20 24 28 32 40 48 64"
lightColor="#3b4045"
darkColor="#e4e4e4"
rsvg="${RSVG_CONVERT:-rsvg-convert}"
lazres="${LAZRES:-lazres}"
build="${1:-$(mktemp -d)}"
mkdir -p "$build"

count=0
body=""
while read -r name; do
  [ -n "$name" ] || continue
  [ -f "$name.svg" ] || { echo "missing icon: $name.svg" >&2; exit 1; }
  # place the icon in its cell of the strip
  body+=$(sed "0,/<svg /s//<svg x=\"$((count * 24))\" y=\"0\" /" "$name.svg")
  count=$((count + 1))
done < icons.txt

resources=()
for theme in light dark; do
  color=$lightColor
  [ $theme = dark ] && color=$darkColor
  strip="$build/icons-$theme.svg"
  printf '<svg xmlns="http://www.w3.org/2000/svg" width="%d" height="24" viewBox="0 0 %d 24" color="%s">\n%s\n</svg>\n' \
    $((count * 24)) $((count * 24)) "$color" "$body" > "$strip"
  for size in $sizes; do
    "$rsvg" --height "$size" --output "$build/icons-$theme-$size.png" "$strip"
    resources+=("$build/icons-$theme-$size.png=ICONS_${theme^^}_$size")
  done
done

"$lazres" ../../Source/Units/lddpicons.res "${resources[@]}" > /dev/null
echo "$count icons written to Source/Units/lddpicons.res"
