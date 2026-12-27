#!/bin/sh
# Builds build/middle-finger.app.
# SIGN_AS names the signing certificate. Without it the app is signed ad hoc, and macOS forgets
# its Accessibility permission on every rebuild.
set -eu
cd "$(dirname "$0")"

app=build/middle-finger.app
version=$(sed -n 's/^ *version: "\(.*\)".*/\1/p' package.blood)

rm -rf "$app"
mkdir -p "$app/Contents/MacOS"
blood build middlefinger.main -o "$app/Contents/MacOS/middle-finger"
sed "s/VERSION/$version/" Info.plist > "$app/Contents/Info.plist"
codesign --force --sign "${SIGN_AS:--}" "$app"
echo "Built $app $version"