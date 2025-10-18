#!/bin/bash

# Display and Screen Settings Configuration Script
# Configures time format and disables screen lock

set -e

echo "🕐 Configuring display and screen settings..."

# Set 12-hour time format
echo "Setting 12-hour time format..."
gsettings set org.gnome.desktop.interface clock-format '12h'

# Disable screen lock
echo "Disabling screen lock..."
gsettings set org.gnome.desktop.screensaver lock-enabled false

# XFCE specific settings (for XFCE desktop)
if [ "$XDG_CURRENT_DESKTOP" = "XFCE" ]; then
    echo "Configuring XFCE specific settings..."
    
    # Disable XFCE screensaver lock
    xfconf-query -c xfce4-screensaver -p /lock/enabled -s false
    
    # Disable screensaver mode
    xfconf-query -c xfce4-screensaver -p /saver/mode -s 0
    
    echo "✅ XFCE settings configured"
fi

# Additional power management settings
echo "Configuring power management..."
gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-ac-type 'nothing'
gsettings set org.gnome.settings-daemon.plugins.power sleep-inactive-battery-type 'nothing'

# Disable automatic screen lock on suspend
gsettings set org.gnome.desktop.screensaver lock-enabled false
gsettings set org.gnome.desktop.screensaver lock-delay 0

echo "✅ Display and screen settings configured!"
echo "🕐 Time format: 12-hour"
echo "🔒 Screen lock: Disabled"
echo "💤 Screensaver: Disabled"
