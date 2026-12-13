#!/bin/bash

# Configuration
REPO_URL="https://github.com/pcbcupid/pcbcupid-hardware-library.git"
# Get the directory where the script is located
TEMPLATE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMP_CLONE_DIR="/tmp/pcbcupid-temp-$$"

echo "🔄 Starting PCBCupid Library Update..."

# 1. Clone the latest repository into a temporary folder
echo "⬇️  Fetching latest libraries from GitHub..."
git clone --depth 1 "$REPO_URL" "$TEMP_CLONE_DIR" -q

if [ $? -ne 0 ]; then
    echo "❌ Failed to clone the repository. Check your internet connection."
    exit 1
fi

# 2. Copy the new symbols
echo "📦 Updating Symbols..."
cp "$TEMP_CLONE_DIR/pcbcupid_symbol_lib.kicad_sym" "$TEMPLATE_DIR/"

# 3. Copy the new footprints (overwrite existing folder)
echo "👣 Updating Footprints..."
rm -rf "$TEMPLATE_DIR/pcbcupid_footprint.pretty"
cp -r "$TEMP_CLONE_DIR/pcbcupid_footprint.pretty" "$TEMPLATE_DIR/"

# 4. Clean up the temporary folder
rm -rf "$TEMP_CLONE_DIR"

echo "✅ Success! Your PCBCupid symbols and footprints are fully up to date."
echo "💡 Tip: Restart KiCad if it was open to load the new components."
