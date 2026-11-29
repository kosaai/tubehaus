#!/bin/bash
set -euo pipefail
dir="$(cd "$(dirname "$0")" && pwd)"
source="$dir/BrandLogo.jpg"
target="$dir/Assets.xcassets/AppIcon.appiconset/icon-1024.png"
test -s "$source"
# Trim the excess white margin of the 384×384 artwork before scaling.
# 228px of visible logo / 252px crop ≈ 90% width. Preserve aspect ratio.
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
sips -s format png -c 252 252 "$source" --out "$tmp/cropped.png"
sips -s format png -z 1024 1024 "$tmp/cropped.png" --out "$target"
sips -g pixelWidth -g pixelHeight -g hasAlpha "$target"
