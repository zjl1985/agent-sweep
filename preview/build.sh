#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
export PATH="$HOME/.blood/bin:$PATH"
src=$(mktemp -d)
git clone -q --filter=blob:none https://github.com/Mail-0/BloodUI "$src"
git -C "$src" checkout -q 21ca1f34935f1bbda31366cae6bc92f4111b3535
cp preview/sweep_demo.blood.in "$src/sweep_demo.blood"
sed 's/^namespace sweep$/namespace bloodui/' catalog.blood > "$src/sweep_catalog.blood"
cp preview/package.lock "$src/package.lock"
sed -i '' '/name: "bloodui"/a\
    entry: "bloodui.main"
' "$src/package.blood"
(cd "$src" && blood build)
app="dist/Codex Sweep Preview.app"
contents="$app/Contents"
mkdir -p "$contents/MacOS" "$contents/Resources"
install -m 755 "$src/bloodui" "$contents/MacOS/sweep"
install -m 644 assets/AppIcon.icns "$contents/Resources/AppIcon.icns"
version=$(awk -F'"' '/version:/ { print $2; exit }' package.blood)
cat > "$contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<plist version="1.0"><dict>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleName</key><string>Codex Sweep Preview</string>
<key>CFBundleIdentifier</key><string>app.codex-clear.bloodui-preview</string>
<key>CFBundleExecutable</key><string>sweep</string>
<key>CFBundleIconFile</key><string>AppIcon.icns</string>
<key>CFBundleShortVersionString</key><string>$version</string>
<key>CFBundleVersion</key><string>$version</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
plutil -lint "$contents/Info.plist"
codesign --force --sign - "$app"
codesign --verify --strict "$app"
touch "$app"
