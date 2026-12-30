#!/usr/bin/env bash

# Bash Directory Analyzer
# Purpose: Analyze directory storage, file counts, and largest items.
# Author: Stacey
# Project: DevSecOps Engineering Portfolio

set -euo pipefail

# Display usage instructions
usage() {
    echo "Usage: $0 <directory_path>"
    echo "Example: $0 /home/user/Documents"
}

# Make sure a directory argument was provided
if [[ $# -ne 1 ]]; then
    echo "Error: Please provide exactly one directory path."
    usage
    exit 1
fi

TARGET_DIR="$1"

# Make sure the directory exists
if [[ ! -d "$TARGET_DIR" ]]; then
    echo "Error: '$TARGET_DIR' is not a valid directory."
    exit 1
fi

echo "Analyzing directory: $TARGET_DIR"
# Find project files while excluding generated and metadata files
find_project_files() {
    find "$TARGET_DIR" \
        -type d \( -name ".git" -o -name "__pycache__" \) -prune -o \
        -type f \
        ! -name ".DS_Store" \
        ! -name "*.pyc" \
        ! -name "directory-analysis-report.txt" \
        -print
}

# Count eligible project files
FILE_COUNT=$(find_project_files | wc -l | tr -d ' ')

# Calculate total directory size in human-readable format
if [[ "$(uname)" == "Darwin" ]]; then
    DIRECTORY_SIZE=$(du -sh "$TARGET_DIR" | cut -f1)
else
    DIRECTORY_SIZE=$(du -sh "$TARGET_DIR" | cut -f1)
fi

# Display directory statistics
echo ""
echo "===== DIRECTORY SUMMARY ====="
echo "Directory: $TARGET_DIR"
echo "Total files: $FILE_COUNT"
echo "Total size: $DIRECTORY_SIZE"
echo "============================="

# Find the five largest files
echo ""
echo "===== FIVE LARGEST FILES ====="

find_project_files |
    while IFS= read -r file; do
        du -h "$file"
    done |
    sort -hr |
    head -n 5

echo "=============================="


# Save analysis results to a report
REPORT_FILE="$TARGET_DIR/directory-analysis-report.txt"

{
    echo "BASH DIRECTORY ANALYSIS REPORT"
    echo "Date: $(date)"
    echo "Directory: $TARGET_DIR"
    echo "Total files: $FILE_COUNT"
    echo "Total size: $DIRECTORY_SIZE"
    echo ""
    echo "FIVE LARGEST FILES"

    find_project_files |
        while IFS= read -r file; do
            du -h "$file"
        done |
        sort -hr |
        head -n 5

} > "$REPORT_FILE"

echo ""
echo "Report saved to: $REPORT_FILE"


