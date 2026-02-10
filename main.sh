#!/bin/bash

# ============================================
# Main Menu Script
# Forensic_File_Tracker Project
# ============================================

while true; do

echo "============================================"
echo "        FORENSIC FILE TRACKER MENU          "
echo "============================================"
echo "1. Create Baseline"
echo "2. Run Integrity Check"
echo "3. View Reports"
echo "4. Exit"
echo "--------------------------------------------"

read -p "Choose an option: " choice

case $choice in

    1)
        echo "[INFO] Running Baseline Creator..."
        ./baseline_creator.sh
        ;;

    2)
        echo "[INFO] Running Integrity Check..."
        ./run_check.sh
        ;;

    3)
        echo "============================================"
        echo "Available Reports:"
        echo "============================================"
        ls Reports
        echo "--------------------------------------------"
        read -p "Enter report filename to view: " reportname
        cat Reports/$reportname
        ;;

    4)
        echo "[EXIT] Closing Forensic File Tracker."
        break
        ;;

    *)
        echo "[ERROR] Invalid option. Please choose again."
        ;;
esac

done
