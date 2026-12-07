#!/bin/bash
# Makes WebP copies of site images at 400, 800 and 1600px wide (never upscaled) in images/opt/,
# and writes their original sizes to _data/images.json so pages can set width/height.
# Needs: sips (macOS) and cwebp (brew install webp). Run from the repo root.
set -euo pipefail
out=images/opt
mkdir -p "$out"
tmp=$(mktemp -d)
json="{"
sep=""
for f in images/profile3.jpg images/profile2.jpeg images/projects/*.png images/projects/*.jpg images/projects/*.gif; do
  [ -e "$f" ] || continue
  name=$(basename "${f%.*}")
  w=$(sips -g pixelWidth "$f" | awk '/pixelWidth/{print $2}')
  h=$(sips -g pixelHeight "$f" | awk '/pixelHeight/{print $2}')
  if [[ "$f" == *.gif ]]; then
    # GIFs are only the originals of the videos (same name, .mp4); they are not published. Their size goes in the JSON.
    widths="[]"
  else
    widths="["
    wsep=""
    for target in 400 800 1600; do
      if [ "$w" -ge "$target" ] || [ "$target" -eq 800 ]; then
        size=$(( w < target ? w : target ))
        sips -s format png --resampleWidth "$size" "$f" --out "$tmp/$name.png" >/dev/null
        cwebp -quiet -q 80 -m 6 "$tmp/$name.png" -o "$out/$name-$target.webp"
        widths+="$wsep$target"
        wsep=","
      fi
    done
    widths+="]"
  fi
  json+="$sep\"$name\":{\"width\":$w,\"height\":$h,\"widths\":$widths}"
  sep=","
done
json+="}"
echo "$json" | python3 -m json.tool > _data/images.json
rm -rf "$tmp"
du -sh "$out"
