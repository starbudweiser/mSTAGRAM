#!/bin/zsh
# Régénère l'icône : icon_1024.png et AppIcon.icns à partir de make_icon.swift.
set -euo pipefail
cd "$(dirname "$0")"
T="$(mktemp -d)"; mkdir "$T/icon.iconset"
swift make_icon.swift icon_1024.png
for s in 16 32 128 256 512; do
  sips -z $s $s icon_1024.png --out "$T/icon.iconset/icon_${s}x${s}.png" >/dev/null
  sips -z $((s*2)) $((s*2)) icon_1024.png --out "$T/icon.iconset/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$T/icon.iconset" -o AppIcon.icns
echo "OK : assets/icon_1024.png, assets/AppIcon.icns"
