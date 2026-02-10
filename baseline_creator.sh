#!/bin/bash

# ============================================
# Baseline Creator Script
# Forensic_File_Tracker Project
# Creates baseline snapshot with SHA256 hashes
# ============================================

echo "============================================"
echo "   FORENSIC FILE TRACKER - BASELINE CREATOR "
echo "============================================"

# Ask user for directory
read -p "Enter directory path to monitor: " TARGET_DIR

# Check if directory exists
if [ ! -d "$TARGET_DIR" ]; then
    echo "[ERROR] Directory does not exist."
    exit 1
fi

# Create Baselines folder if not exists
mkdir -p Baselines

# Baseline file name with timestamp
BASELINE_FILE="Baselines/baseline_$(date +%Y-%m-%d_%H-%M-%S).txt"

echo "[INFO] Creating baseline..."
echo "Directory: $TARGET_DIR" > "$BASELINE_FILE"
echo "Timestamp: $(date)" >> "$BASELINE_FILE"
echo "--------------------------------------------" >> "$BASELINE_FILE"

# Generate file hashes
find "$TARGET_DIR" -type f -exec sha256sum {} \; >> "$BASELINE_FILE"

echo "--------------------------------------------" >> "$BASELINE_FILE"
echo "[SUCCESS] Baseline saved as: $BASELINE_FILE"
