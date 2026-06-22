#!/bin/bash

# SYNOPSIS: Automated Ubuntu/Debian Update & Cleanup Script
# DESCRIPTION: Updates package lists, upgrades installed packages, and cleans up orphaned dependencies.

echo "========================================"
echo " Starting System Update and Cleanup... "
echo "========================================"

# Check if script is run as root (sudo)
if [ "$EUID" -ne 0 ]; then 
  echo "Please run this script as root or using sudo."
  exit
fi

# 1. Update package lists
echo "[1/4] Updating package lists..."
apt-get update -y

# 2. Upgrade installed packages
echo "[2/4] Upgrading installed packages..."
apt-get upgrade -y

# 3. Remove orphaned packages (no longer needed)
echo "[3/4] Removing orphaned and unused packages..."
apt-get autoremove -y

# 4. Clean up local repository of retrieved package files
echo "[4/4] Cleaning up apt cache..."
apt-get clean

echo "========================================"
echo " System update successfully completed!  "
echo "========================================"
