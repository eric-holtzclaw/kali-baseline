# Kali Baseline Configuration

This repository contains the baseline configuration for a Kali Linux system, including all installed packages, custom configurations, and setup scripts to recreate the environment.

## System Information

- **OS**: Kali GNU/Linux Rolling 2025.3
- **Kernel**: 6.16.8+kali-amd64
- **Architecture**: x86_64
- **Total Packages**: ~2943 installed packages

## Quick Setup

To recreate this environment on a fresh Kali installation:

```bash
# Clone this repository
git clone <repository-url>
cd kali-baseline

# Run the main installation script
sudo ./install.sh

# Or run individual components
./scripts/install-packages.sh
./scripts/install-tools.sh
./scripts/setup-configs.sh
```

## Contents

- `packages/` - Package lists and installation scripts
- `configs/` - Configuration files and dotfiles
- `scripts/` - Automated installation and setup scripts
  - `configure_xfce_display.sh` - Configure 12-hour clock and disable screen lock (XFCE)
  - `add_cursor_to_panel.sh` - Add Cursor app to XFCE panel launcher
  - See `CFORD_xfce_display_config.md` and `CFORD_cursor_panel_launcher.md` for documentation
- `tools/` - Custom tools and utilities
- `docs/` - Documentation and notes

## Features

- Automated package installation
- Custom tool installations (Go, Python packages, etc.)
- Configuration file management
- XFCE desktop configuration (12-hour clock, screen lock disable, panel launchers)
- Environment setup scripts
- Backup and restore capabilities

## XFCE Configuration Scripts

### Display Settings
```bash
./scripts/configure_xfce_display.sh
```
Configures:
- 12-hour clock format with AM/PM
- Disabled screen locking on suspend/hibernate
- Disabled screen locking on session shutdown
- Disabled screensaver lock

### Panel Launcher
```bash
./scripts/add_cursor_to_panel.sh
```
Adds Cursor application to XFCE panel launcher for quick access.

See CFORD documentation files in `scripts/` directory for complete details.
