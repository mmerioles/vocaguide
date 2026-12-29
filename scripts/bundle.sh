#!/bin/bash
# Builds Vocaguide.app into build/.
set -euo pipefail
cd "$(dirname "$0")/.."
swift build -c release --product Vocaguide
app=build/Vocaguide.app/Contents
mkdir -p "$app/MacOS" "$app/Resources" build/Vocaguide.iconset
cp "$(swift build -c release --show-bin-path)/Vocaguide" "$app/MacOS/Vocaguide"
for size in 16 32 128 256 512; do
  icon="build/Vocaguide.iconset/icon_${size}x${size}"
  sips -Z "$size" assets/Vocaguide.png --out "$icon.png" >/dev/null
  sips -Z "$((size * 2))" assets/Vocaguide.png --out "$icon@2x.png" >/dev/null
done
iconutil -c icns build/Vocaguide.iconset -o "$app/Resources/Vocaguide.icns"
cat > "$app/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Vocaguide</string>
<key>CFBundleIconFile</key><string>Vocaguide.icns</string>
<key>CFBundleIdentifier</key><string>com.mmerioles.vocaguide</string>
<key>CFBundleExecutable</key><string>Vocaguide</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.1</string>
<key>LSMinimumSystemVersion</key><string>14.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
codesign --force --sign - build/Vocaguide.app
