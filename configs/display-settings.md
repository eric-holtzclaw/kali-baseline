# Display and Screen Settings

## Time Format Configuration
- **Format**: 12-hour (AM/PM)
- **Setting**: `org.gnome.desktop.interface clock-format = '12h'`

## Screen Lock Settings
- **Lock Enabled**: false
- **Lock Delay**: 0 seconds
- **Screensaver Mode**: Disabled

## XFCE Specific Settings
- **XFCE Screensaver Lock**: Disabled
- **XFCE Screensaver Mode**: 0 (disabled)

## Power Management
- **Sleep on AC**: Disabled
- **Sleep on Battery**: Disabled

## Commands Applied

### GNOME/GTK Settings
```bash
gsettings set org.gnome.desktop.interface clock-format '12h'
gsettings set org.gnome.desktop.screensaver lock-enabled false
gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-ac-type 'nothing'
gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-battery-type 'nothing'
```

### XFCE Settings
```bash
xfconf-query -c xfce4-screensaver -p /lock/enabled -s false
xfconf-query -c xfce4-screensaver -p /saver/mode -s 0
```

## Verification Commands
```bash
# Check time format
gsettings get org.gnome.desktop.interface clock-format

# Check screen lock
gsettings get org.gnome.desktop.screensaver lock-enabled

# Check XFCE lock (if using XFCE)
xfconf-query -c xfce4-screensaver -p /lock/enabled
```
