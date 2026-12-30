# Bash Directory Analyzer

## Overview

A Bash automation tool that analyzes directory contents and generates a report containing file counts, directory size, and the five largest files.

## Features

- Validates directory input.
- Counts eligible files recursively.
- Calculates directory size.
- Identifies the five largest files.
- Excludes Git metadata and generated Python files from file listings.
- Generates a timestamped text report.
- Uses reusable Bash functions.
- Validated with ShellCheck.

## Technologies

- Bash
- macOS / Linux command-line utilities
- ShellCheck

## Usage

```bash
chmod +x directory_analyzer.sh
./directory_analyzer.sh /path/to/directory
```

## Static Analysis

The script was analyzed using ShellCheck version 0.12.0.

**Result:** No issues reported.

Run the following command to perform the analysis:

```bash
shellcheck directory_analyzer.sh
```

## Example Output

```text
===== DIRECTORY SUMMARY =====
Directory: .
Total files: 32
Total size: 776K
=============================

===== FIVE LARGEST FILES =====
160K    ./ansible/screenshots/nginx-deployment.png
8.0K    ./README.md
==============================
```

## Learning Objectives

This project demonstrates:

- Bash scripting fundamentals
- Variables and command substitution
- Functions and reusable code
- Conditional statements
- File searching and filtering
- Command pipelines
- Output redirection
- Input validation and error handling
- Static analysis with ShellCheck

## Future Improvements

- Add automated tests.
- Add an option to specify a custom report location.
- Integrate ShellCheck into GitHub Actions CI.

