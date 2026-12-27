#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
export PATH="$HOME/.blood/bin:$PATH"
blood build
app="dist/Codex Sweep.app"
contents="$app/Contents"
mkdir -p "$contents/MacOS" "$contents/Resources"
install -m 755 sweep "$contents/MacOS/sweep"
install -m 644 assets/AppIcon.icns "$contents/Resources/AppIcon.icns"
version=$(awk -F'"' '/version:/ { print $2; exit }' package.blood)
cat > "$contents/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<plist version="1.0"><dict>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleName</key><string>Codex Sweep</string>
<key>CFBundleIdentifier</key><string>app.codex-clear.desktop</string>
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
