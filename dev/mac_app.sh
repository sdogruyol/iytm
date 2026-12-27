#!/bin/bash
# Puts iytm.app together: ./dev/mac_app.sh [folder], the current one unless
# given. The release build goes into a bundle with its icon and version, signed
# for this Mac only (ad hoc) unless IYTM_SIGN names an identity.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
out="$(mkdir -p "${1:-.}" && cd "${1:-.}" && pwd)"
app="$out/iytm.app"
version="$(sed -n 's/^pub VERSION = "\(.*\)"$/\1/p' "$root/iytm/version.iyi")"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

cd "$root"
# The oldest macOS it opens on; without this, only the one it is built on. The
# same as in assets/Info.plist.
export MACOSX_DEPLOYMENT_TARGET=12.0
iyi build --release iytm.iyi -o "$work/iytm"

mkdir "$work/iytm.iconset"
for side in 16 32 128 256 512; do
  sips -z $side $side assets/icon.png --out "$work/iytm.iconset/icon_${side}x${side}.png" > /dev/null
  half=$((side / 2))
  case $half in
    16 | 128 | 256) cp "$work/iytm.iconset/icon_${side}x${side}.png" "$work/iytm.iconset/icon_${half}x${half}@2x.png" ;;
  esac
done

rm -rf "$app"
mkdir -p "$app/Contents/MacOS" "$app/Contents/Resources"
cp "$work/iytm" "$app/Contents/MacOS/iytm"
cp LICENSE THIRD-PARTY.txt "$app/Contents/Resources/"
iconutil -c icns "$work/iytm.iconset" -o "$app/Contents/Resources/iytm.icns"
sed "s/@VERSION@/$version/" assets/Info.plist > "$app/Contents/Info.plist"
plutil -lint -s "$app/Contents/Info.plist"
codesign --force --sign "${IYTM_SIGN:--}" "$app" 2> /dev/null
codesign --verify --strict "$app"
echo "$app: $version, $(du -sh "$app" | cut -f1 | tr -d ' ')"
