#!/bin/bash
# Builds Vocabuild.app into build/.
set -euo pipefail
cd "$(dirname "$0")/.."
swift build -c release --product Vocabuild
app=build/Vocabuild.app/Contents
mkdir -p "$app/MacOS"
cp "$(swift build -c release --show-bin-path)/Vocabuild" "$app/MacOS/Vocabuild"
cat > "$app/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleName</key><string>Vocabuild</string>
<key>CFBundleIdentifier</key><string>com.mmerioles.vocabuild</string>
<key>CFBundleExecutable</key><string>Vocabuild</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.1</string>
<key>LSMinimumSystemVersion</key><string>14.0</string>
<key>NSHighResolutionCapable</key><true/>
</dict></plist>
PLIST
codesign --force --sign - build/Vocabuild.app
