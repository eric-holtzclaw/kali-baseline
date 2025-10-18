#!/bin/bash

# Package Installation Script
# Installs all packages found in the system analysis

set -e

echo "📦 Installing packages from analysis..."

# Read from our package lists
if [ -f "packages/apt-packages.txt" ]; then
    echo "Installing packages from apt list..."
    # Extract package names (remove version info)
    grep -v "WARNING" packages/apt-packages.txt | cut -d'/' -f1 | grep -v "^Listing" | head -50 | while read pkg; do
        if [ ! -z "$pkg" ]; then
            echo "Installing: $pkg"
            sudo apt install -y "$pkg" 2>/dev/null || echo "Failed to install: $pkg"
        fi
    done
fi

# Install Python packages
if [ -f "packages/python-packages.txt" ]; then
    echo "Installing Python packages..."
    pip3 install -r packages/python-packages.txt 2>/dev/null || echo "Some Python packages failed to install"
fi

echo "✅ Package installation completed!"
