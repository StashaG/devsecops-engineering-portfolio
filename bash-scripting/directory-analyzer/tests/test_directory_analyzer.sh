#!/usr/bin/env bash

# Automated tests for Bash Directory Analyzer

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCRIPT="$SCRIPT_DIR/../directory_analyzer.sh"

TEST_DIR=$(mktemp -d)
trap 'rm -rf "$TEST_DIR"' EXIT

PASS_COUNT=0

# Test 1: Script rejects missing arguments
if "$SCRIPT" > /dev/null 2>&1; then
    echo "FAIL: Script accepted missing arguments."
    exit 1
else
    echo "PASS: Missing argument validation."
    ((PASS_COUNT+=1))
fi

# Test 2: Script rejects invalid directories
if "$SCRIPT" "/fake/directory" > /dev/null 2>&1; then
    echo "FAIL: Script accepted an invalid directory."
    exit 1
else
    echo "PASS: Invalid directory validation."
    ((PASS_COUNT+=1))
fi

# Create test files
mkdir -p "$TEST_DIR/project/.git"
mkdir -p "$TEST_DIR/project/__pycache__"

touch "$TEST_DIR/project/normal.txt"
touch "$TEST_DIR/project/.DS_Store"
touch "$TEST_DIR/project/__pycache__/cache.pyc"
touch "$TEST_DIR/project/.git/hidden.txt"

# Test 3: Script counts eligible files
OUTPUT=$("$SCRIPT" "$TEST_DIR/project")

if [[ "$OUTPUT" == *"Total files: 1"* ]]; then
    echo "PASS: File counting and exclusions."
    ((PASS_COUNT+=1))
else
    echo "FAIL: File count or exclusions are incorrect."
    exit 1
fi

# Test 4: Script generates a report
if [[ -f "$TEST_DIR/project/directory-analysis-report.txt" ]]; then
    echo "PASS: Report generation."
    ((PASS_COUNT+=1))
else
    echo "FAIL: Report was not generated."
    exit 1
fi

echo ""
echo "=============================="
echo "Tests passed: $PASS_COUNT of 4"
echo "=============================="

