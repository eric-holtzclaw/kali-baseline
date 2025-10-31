#!/bin/bash
#
# XFCE Display Configuration Script
# Configures 12-hour clock format and disables screen locking
#
# Usage: ./configure_xfce_display.sh
#

set -e

echo "Configuring XFCE display settings..."
echo "===================================="

# 1. Configure panel clock to 12-hour format with AM/PM
echo "[1/4] Setting panel clock to 12-hour format..."
if xfconf-query -c xfce4-panel -p /plugins/plugin-19/digital-time-format >/dev/null 2>&1; then
    xfconf-query -c xfce4-panel -p /plugins/plugin-19/digital-time-format -s "%I:%M %p"
    echo "    ✓ Clock format set to 12-hour with AM/PM"
else
    echo "    ✗ Clock plugin not found. Checking available plugins..."
    xfconf-query -c xfce4-panel -p /plugins -l -v | grep -i clock || echo "    ⚠ No clock plugin found"
fi

# 2. Disable screen lock on suspend/hibernate
echo "[2/4] Disabling screen lock on suspend/hibernate..."
if xfconf-query -c xfce4-power-manager -p /xfce4-power-manager/lock-screen-suspend-hibernate >/dev/null 2>&1; then
    xfconf-query -c xfce4-power-manager -p /xfce4-power-manager/lock-screen-suspend-hibernate -s false
    echo "    ✓ Screen lock disabled on suspend/hibernate"
else
    xfconf-query -c xfce4-power-manager -p /xfce4-power-manager/lock-screen-suspend-hibernate -n -t bool -s false
    echo "    ✓ Screen lock disabled on suspend/hibernate (created new setting)"
fi

# 3. Disable screen lock on session shutdown/logout
echo "[3/4] Disabling screen lock on session shutdown..."
if xfconf-query -c xfce4-session -p /shutdown/LockScreen >/dev/null 2>&1; then
    xfconf-query -c xfce4-session -p /shutdown/LockScreen -s false
    echo "    ✓ Screen lock disabled on session shutdown"
else
    xfconf-query -c xfce4-session -p /shutdown/LockScreen -n -t bool -s false
    echo "    ✓ Screen lock disabled on session shutdown (created new setting)"
fi

# 4. Disable screensaver lock if present
echo "[4/4] Disabling screensaver lock..."
if xfconf-query -c xfce4-screensaver -l >/dev/null 2>&1; then
    if xfconf-query -c xfce4-screensaver -p /lock-enabled >/dev/null 2>&1; then
        xfconf-query -c xfce4-screensaver -p /lock-enabled -s false
        echo "    ✓ Screensaver lock disabled"
    fi
    if xfconf-query -c xfce4-screensaver -p /idle-activation-enabled >/dev/null 2>&1; then
        xfconf-query -c xfce4-screensaver -p /idle-activation-enabled -s false
        echo "    ✓ Screensaver idle activation disabled"
    fi
else
    echo "    ℹ xfce4-screensaver not configured (skipping)"
fi

echo ""
echo "===================================="
echo "✓ Configuration complete!"
echo ""
echo "Changes applied:"
echo "  • Panel clock: 12-hour format with AM/PM"
echo "  • Screen lock: Disabled on suspend/hibernate"
echo "  • Screen lock: Disabled on session shutdown"
echo "  • Screensaver: Lock and idle activation disabled"
echo ""
echo "Note: If the panel clock doesn't update immediately,"
echo "      you may need to restart the panel or log out/in."

