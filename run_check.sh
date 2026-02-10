#!/bin/bash

# ============================================
# Run Check Script
# Forensic_File_Tracker Project
# Compares current directory state with baseline
# ============================================

echo "============================================"
echo "     FORENSIC FILE TRACKER - RUN CHECK      "
echo "============================================"

# Ask user for baseline file
read -p "Enter baseline file path: " BASELINE_FILE

# Validate baseline file
if [ ! -f "$BASELINE_FILE" ]; then
    echo "[ERROR] Baseline file not found."
    exit 1
fi

# Ask user for directory to scan
read -p "Enter directory path to re-check: " TARGET_DIR

if [ ! -d "$TARGET_DIR" ]; then
    echo "[ERROR] Directory does not exist."
    exit 1
fi

# Create temp file for new snapshot
TEMP_FILE="temp_scan.txt"

echo "[INFO] Scanning current directory state..."
find "$TARGET_DIR" -type f -exec sha256sum {} \; > "$TEMP_FILE"

# Output report folder
mkdir -p Reports

REPORT_FILE="Reports/report_$(date +%Y-%m-%d_%H-%M-%S).txt"

echo "============================================" > "$REPORT_FILE"
echo "      FORENSIC FILE TRACKER REPORT          " >> "$REPORT_FILE"
echo "============================================" >> "$REPORT_FILE"
echo "Baseline Used: $BASELINE_FILE" >> "$REPORT_FILE"
echo "Directory Checked: $TARGET_DIR" >> "$REPORT_FILE"
echo "Timestamp: $(date)" >> "$REPORT_FILE"
echo "--------------------------------------------" >> "$REPORT_FILE"

# Compare baseline vs current scan
echo "[INFO] Comparing baseline and current scan..."

echo "" >> "$REPORT_FILE"
echo "MODIFIED FILES:" >> "$REPORT_FILE"
grep -Fvxf "$BASELINE_FILE" "$TEMP_FILE" | head -n 20 >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "DELETED FILES:" >> "$REPORT_FILE"
grep -Fvxf "$TEMP_FILE" "$BASELINE_FILE" | head -n 20 >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "--------------------------------------------" >> "$REPORT_FILE"
echo "[SUCCESS] Report generated: $REPORT_FILE"

# Cleanup temp file
rm "$TEMP_FILE"
