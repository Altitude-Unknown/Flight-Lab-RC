#!/bin/bash
# Creates the DMG for the app built on the current machine architecture; the
# universal (arm64 + x86_64) merge is performed separately in the GitHub
# Action workflow.
set -euo pipefail

APP_BUNDLE="${1}"
OUTPUT_DIR="${2:-.}"

if [ -z "$APP_BUNDLE" ] || [ ! -d "$APP_BUNDLE" ]; then
    echo "Usage: $0 <app_bundle> [output_dir]"
    echo "Example: $0 'dist/Flight Lab RC.app' dist"
    exit 1
fi

mkdir -p "$OUTPUT_DIR"

# Extract version from VERSIONS.txt if it exists
VERSION="1.0.2"
if [ -f "VERSIONS.txt" ]; then
    VERSION=$(grep -o "Version [0-9.]*" VERSIONS.txt | head -1 | cut -d' ' -f2 || echo "1.0.2")
fi

APP_NAME="Flight Lab RC"
DMG_FILE="$OUTPUT_DIR/Flight-Lab-RC-macOS-${VERSION}.dmg"
TEMP_DIR=$(mktemp -d /tmp/flight_lab_rc_dmg.XXXXXX)

# Best-effort detach any mounted Flight Lab RC volume and clear stale DMG
hdiutil info | awk '/Flight Lab RC/{print $1}' | xargs -I{} hdiutil detach {} 2>/dev/null || true
[ -f "$DMG_FILE" ] && rm -f "$DMG_FILE"

echo "Creating DMG for Flight Lab RC v$VERSION..."
cp -r "$APP_BUNDLE" "$TEMP_DIR/"
[ -f "LICENSE.txt" ] && cp LICENSE.txt "$TEMP_DIR/" || true
[ -f "README.md" ] && cp README.md "$TEMP_DIR/" || true
[ -f "FLIGHT_LAB.md" ] && cp FLIGHT_LAB.md "$TEMP_DIR/" || true
ln -s /Applications "$TEMP_DIR/Applications"

hdiutil create -volname "$APP_NAME" \
    -srcfolder "$TEMP_DIR" \
    -ov \
    -format UDZO \
    "$DMG_FILE"
rm -rf "$TEMP_DIR"

DMG_SIZE=$(du -h "$DMG_FILE" | awk '{print $1}')
echo "✓ DMG created: $DMG_FILE ($DMG_SIZE)"
