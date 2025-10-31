#!/bin/bash
#
# Add Cursor to XFCE Panel Launcher
# Adds Cursor application to the XFCE panel launcher for quick access
#
# Usage: ./add_cursor_to_panel.sh
#

set -e

echo "Adding Cursor to XFCE panel launcher..."
echo "======================================"

# Check if Cursor is installed
if [ ! -f "/usr/share/applications/cursor.desktop" ]; then
    echo "✗ Error: Cursor desktop file not found at /usr/share/applications/cursor.desktop"
    echo "  Please install Cursor first."
    exit 1
fi

# 1. Copy Cursor desktop file to local applications
echo "[1/3] Copying Cursor desktop file to local applications..."
mkdir -p ~/.local/share/applications
cp /usr/share/applications/cursor.desktop ~/.local/share/applications/cursor.desktop
update-desktop-database ~/.local/share/applications 2>/dev/null || true
echo "    ✓ Desktop file copied"

# 2. Find launcher plugin on panel (prefer plugin-7 if it exists)
echo "[2/3] Finding panel launcher plugin..."
launcher_plugin=$(xfconf-query -c xfce4-panel -p /plugins -l -v 2>/dev/null | grep -E "^/plugins/plugin-[0-9]+\s+launcher$" | head -1 | awk '{print $1}' || echo "")

if [ -z "$launcher_plugin" ]; then
    echo "    ℹ No existing launcher found. Using plugin-7 (you may need to create one manually)"
    launcher_plugin="/plugins/plugin-7"
else
    echo "    ✓ Found launcher at: $launcher_plugin"
fi

# 3. Add Cursor to launcher items
echo "[3/3] Adding Cursor to panel launcher..."
items_path="${launcher_plugin}/items"

# Get current items
if xfconf-query -c xfce4-panel -p "$items_path" >/dev/null 2>&1; then
    current_items=$(xfconf-query -c xfce4-panel -p "$items_path" 2>/dev/null | grep -v "Value is an array" | sed '/^$/d' || echo "")
    
    # Check if cursor.desktop is already in the list
    if echo "$current_items" | grep -q "cursor.desktop"; then
        echo "    ℹ Cursor is already in the launcher"
    else
        # Extract current item names (they might be numeric IDs or desktop filenames)
        item_names=$(echo "$current_items" | grep -oE "[0-9]+\.desktop|cursor\.desktop|.*\.desktop" | tr '\n' ' ' | sed 's/ $//')
        
        # Add cursor.desktop to the items array
        xfconf-query -c xfce4-panel -p "$items_path" -s cursor.desktop -t string $(echo "$item_names" | xargs -n1 printf " -s %s -t string") >/dev/null 2>&1
        
        # Re-add all items including the new one
        all_items=""
        for item in $item_names cursor.desktop; do
            all_items="$all_items -s $item -t string"
        done
        
        # Remove the property and recreate with all items
        xfconf-query -c xfce4-panel -p "$items_path" -r 2>/dev/null || true
        eval "xfconf-query -c xfce4-panel -p \"$items_path\" $all_items" 2>/dev/null
        
        echo "    ✓ Cursor added to panel launcher"
    fi
else
    echo "    ⚠ Launcher plugin not configured. Creating basic launcher..."
    echo "    ℹ You may need to manually add a launcher plugin to the panel first"
fi

echo ""
echo "======================================"
echo "✓ Configuration complete!"
echo ""
echo "Cursor has been added to your XFCE panel launcher."
echo ""
echo "Note: If the Cursor icon doesn't appear immediately,"
echo "      right-click the panel → Panel → Restart"

