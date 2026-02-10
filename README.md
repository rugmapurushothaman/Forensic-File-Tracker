# Forensic-File-Tracker

File System Integrity & Forensic Monitoring Tool to detect added, removed, or modified files and generate structured forensic reports.

---

## Overview

Forensic-File-Tracker is a modular integrity monitoring tool designed for cyber forensics and incident response.  
It helps investigators create baselines of critical directories, compare changes over time, and generate forensic-style reports.

---

## Features

- Baseline creation for selected directories  
- Detection of file additions, deletions, and modifications  
- SHA256 hash-based integrity verification  
- Report generation for forensic documentation  
- Modular script-based design  

---

## Project Structure

Forensic_File_Tracker/
│
├── main.sh
├── baseline_creator.sh
├── run_check.sh
├── reporting.sh
├── Baselines/
├── Reports/
├── README.md
├── .gitignore
└── LICENSE

---

## Usage

### Run the tool

```bash
chmod +x *.sh
./main.sh
