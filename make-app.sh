#!/bin/sh
# Builds "Vault Graph.app" next to this script. Double-click it, or drag it to /Applications.
set -eu
cd "$(dirname "$0")"
PATH="$HOME/.blood/bin:$PATH"
app="Vault Graph.app"
blood pkg fetch
blood build -o vaultgraph
rm -rf "$app"
mkdir -p "$app/Contents/MacOS"
cp vaultgraph "$app/Contents/MacOS/vaultgraph"
cat > "$app/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key><string>Vault Graph</string>
    <key>CFBundleIdentifier</key><string>local.vaultgraph</string>
    <key>CFBundleExecutable</key><string>vaultgraph</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>CFBundleShortVersionString</key><string>0.1.0</string>
    <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST
# An unsigned bundle is refused on Apple silicon; this signs it for this Mac only.
codesign --force --sign - "$app"
echo "built $app"
