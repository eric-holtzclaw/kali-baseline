#!/bin/bash

# Backup Current System Script
# Creates a backup of the current system configuration

set -e

echo "💾 Creating system backup..."

# Create backup directory with timestamp
BACKUP_DIR="system-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

# Backup package lists
echo "📦 Backing up package lists..."
dpkg -l > "$BACKUP_DIR/installed-packages.txt"
apt list --installed > "$BACKUP_DIR/apt-packages.txt" 2>/dev/null || true
pip3 list > "$BACKUP_DIR/python-packages.txt" 2>/dev/null || true

# Backup configuration files
echo "⚙️ Backing up configuration files..."
mkdir -p "$BACKUP_DIR/configs"
cp ~/.zshrc "$BACKUP_DIR/configs/" 2>/dev/null || true
cp ~/.bashrc "$BACKUP_DIR/configs/" 2>/dev/null || true
cp ~/.profile "$BACKUP_DIR/configs/" 2>/dev/null || true

# Backup environment
echo "🌍 Backing up environment..."
env > "$BACKUP_DIR/environment.txt"
echo $SHELL > "$BACKUP_DIR/shell-info.txt"

# Backup system info
echo "ℹ️ Backing up system information..."
uname -a > "$BACKUP_DIR/system-info.txt"
lsb_release -a > "$BACKUP_DIR/os-info.txt" 2>/dev/null || true

# Backup bash history
echo "📜 Backing up bash history..."
cp ~/.bash_history "$BACKUP_DIR/" 2>/dev/null || true

# Create archive
echo "📦 Creating backup archive..."
tar -czf "${BACKUP_DIR}.tar.gz" "$BACKUP_DIR"
rm -rf "$BACKUP_DIR"

echo "✅ System backup completed: ${BACKUP_DIR}.tar.gz"
