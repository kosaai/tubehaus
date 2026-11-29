#!/bin/bash
set -euo pipefail
dir="$(cd "$(dirname "$0")" && pwd)"
source="$dir/BrandLogo.jpg"
target="$dir/Assets.xcassets/AppIcon.appiconset/icon-1024.png"
test -s "$source"
sips -s format png -z 1024 1024 "$source" --out "$target"
sips -g pixelWidth -g pixelHeight -g hasAlpha "$target"
