# CFORD Documentation: Cursor Panel Launcher Configuration

## Change
Added Cursor application to XFCE panel launcher for quick access from the Kali app bar.

### Specific Changes:
1. **Desktop File Installation**: Copied Cursor desktop file from `/usr/share/applications/` to `~/.local/share/applications/` for user-specific customization
2. **Panel Launcher Integration**: Added Cursor to XFCE panel launcher plugin (plugin-7) items array
3. **Desktop Database Update**: Updated local desktop database to recognize the application

## File
- **Configuration Script**: `add_cursor_to_panel.sh`
  - Location: `/unified-wifi-scanner/add_cursor_to_panel.sh`
  - Purpose: Automates adding Cursor to XFCE panel launcher
  - Method: Uses `xfconf-query` to modify XFCE panel launcher settings

- **XFCE Settings Modified**:
  - `xfce4-panel`: `/plugins/plugin-7/items` → Added `cursor.desktop` to launcher items array
  - Local desktop file: `~/.local/share/applications/cursor.desktop` (copied from system location)

- **Dependencies**:
  - Requires Cursor to be installed at `/usr/share/applications/cursor.desktop`
  - Requires XFCE panel with launcher plugin configured

## Owner
**Eric** (System Administrator)
- Configuration applied: 2025-01-04
- Script created: 2025-01-04

## Reason
1. **Quick Access**: Adding Cursor to the panel launcher provides one-click access to the AI code editor
2. **Workflow Efficiency**: Eliminates need to search through application menu during development and WiFi scanning operations
3. **Kali Linux Workflow**: Security professionals benefit from quick access to development tools like Cursor while performing security assessments
4. **User Experience**: Streamlined access to commonly used applications improves productivity

## Date
- **Configuration Applied**: 2025-01-04
- **Documentation Created**: 2025-01-04
- **Script Commit**: 2025-01-04

---

## Implementation Details

### Prerequisites
- Cursor must be installed on the system
- XFCE desktop environment with panel configured
- Launcher plugin enabled on the panel

### Verification
To verify Cursor was added to the panel:

```bash
# Check if desktop file exists locally
ls -la ~/.local/share/applications/cursor.desktop

# Check panel launcher items
xfconf-query -c xfce4-panel -p /plugins/plugin-7/items -l -v
```

### Manual Panel Restart (if needed)
If the Cursor icon doesn't appear immediately:
```bash
# Option 1: Restart panel via command
xfce4-panel --restart

# Option 2: Right-click panel → Panel → Restart
```

### Removing Cursor from Panel
To remove Cursor from the panel launcher:

```bash
# Get current items
current=$(xfconf-query -c xfce4-panel -p /plugins/plugin-7/items)

# Remove cursor.desktop and recreate array without it
# (This would need manual adjustment based on current items)
xfconf-query -c xfce4-panel -p /plugins/plugin-7/items -r
# Then recreate with items excluding cursor.desktop
```

Or simply remove the desktop file:
```bash
rm ~/.local/share/applications/cursor.desktop
update-desktop-database ~/.local/share/applications
```

---

## Related Files
- This configuration is part of the unified-wifi-scanner repository
- Complements XFCE display configuration (`configure_xfce_display.sh`)
- Aligns with CFORD principles: Context-Focused, Organized, Research-Driven
- Maintains single source of truth for system configuration documentation

