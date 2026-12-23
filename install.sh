#!/usr/bin/env bash
# Builds VSCode-to-RSCode.app and makes it the default handler for vscode:// links.
set -euo pipefail

APP="${APP:-$HOME/Applications/VSCode-to-RSCode.app}"
BUNDLE_ID="local.vscode-to-rscode"
SRC="$(cd "$(dirname "$0")" && pwd)/shim.applescript"
PLIST="$APP/Contents/Info.plist"
PB=/usr/libexec/PlistBuddy
LSREGISTER=/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Support/lsregister

command -v duti >/dev/null || { echo "duti not found: brew install duti" >&2; exit 1; }

/bin/mkdir -p "$(dirname "$APP")"
/bin/rm -rf "$APP"
/usr/bin/osacompile -o "$APP" "$SRC"

$PB -c "Set :CFBundleIdentifier $BUNDLE_ID" "$PLIST" 2>/dev/null || $PB -c "Add :CFBundleIdentifier string $BUNDLE_ID" "$PLIST"
$PB -c "Add :LSUIElement bool true" "$PLIST"
$PB -c "Add :CFBundleURLTypes array" "$PLIST"
$PB -c "Add :CFBundleURLTypes:0 dict" "$PLIST"
$PB -c "Add :CFBundleURLTypes:0:CFBundleURLName string VSCode URL" "$PLIST"
$PB -c "Add :CFBundleURLTypes:0:CFBundleURLSchemes array" "$PLIST"
$PB -c "Add :CFBundleURLTypes:0:CFBundleURLSchemes:0 string vscode" "$PLIST"

/usr/bin/codesign --force --deep --sign - "$APP"
"$LSREGISTER" -f "$APP"
duti -s "$BUNDLE_ID" vscode
echo "vscode:// handler: $(duti -d vscode)"
