# Bash Directory Analyzer

[![Bash Directory Analyzer CI](https://github.com/stashag/devsecops-engineering-portfolio/actions/workflows/bash-analyzer.yml/badge.svg)](https://github.com/stashag/devsecops-engineering-portfolio/actions/workflows/bash-analyzer.yml)

## Overview

The Bash Directory Analyzer is a command-line automation tool that analyzes directory contents and generates a timestamped report containing file statistics and storage information.

This project demonstrates practical Bash scripting, command-line automation, static code analysis, automated testing, and Continuous Integration (CI).

## Project Objectives

- Develop practical Bash scripting skills.
- Automate routine directory analysis tasks.
- Practice input validation and error handling.
- Implement reusable functions.
- Apply static analysis and automated testing.
- Integrate automated quality checks using GitHub Actions.

## Features

- Validates directory path arguments.
- Counts eligible files recursively.
- Calculates total directory storage size.
- Identifies the five largest eligible files.
- Excludes Git metadata and generated Python files from file listings.
- Generates a timestamped text report.
- Supports macOS and Linux environments.

## Technologies and Tools

| Technology | Purpose |
|---|---|
| Bash | Scripting and automation |
| Git | Version control |
| GitHub | Source code repository |
| ShellCheck | Static analysis |
| GitHub Actions | Continuous Integration |
| Linux / macOS | Command-line environments |

## Project Structure

```text
directory-analyzer/
├── directory_analyzer.sh
├── README.md
└── tests/
    └── test_directory_analyzer.sh
```

## Prerequisites

- macOS or Linux
- Bash
- Git (for cloning the repository)
- ShellCheck (for static analysis)

## Installation

Clone the repository:

```bash
git clone https://github.com/stashag/devsecops-engineering-portfolio.git
```

Navigate to the project:

```bash
cd devsecops-engineering-portfolio/bash-scripting/directory-analyzer
```

Make the script executable:

```bash
chmod +x directory_analyzer.sh
```

## Usage

Run the analyzer by providing a directory path:

```bash
./directory_analyzer.sh /path/to/directory
```

Example:

```bash
./directory_analyzer.sh .
```

The script displays the directory summary and five largest eligible files in the terminal.

A report named `directory-analysis-report.txt` is also generated inside the target directory.

**Note:** The file count and largest-files listing exclude Git metadata, macOS metadata, Python cache directories, compiled Python files, and the generated report. The total directory size reflects the entire directory, including excluded items.

## Automated Testing

Run the automated test suite:

```bash
bash tests/test_directory_analyzer.sh
```

The test suite currently validates:

1. Missing argument handling.
2. Invalid directory handling.
3. File counting and exclusion logic.
4. Report generation.

## Static Code Analysis

Run ShellCheck:

```bash
shellcheck directory_analyzer.sh
```

ShellCheck version 0.12.0 was used during development.

**Local validation result:** No issues reported.

## Continuous Integration

GitHub Actions automatically executes quality checks when changes are pushed to the `main` branch or a pull request targets `main`.

The workflow performs:

1. Repository checkout.
2. ShellCheck installation.
3. Static analysis of both Bash scripts.
4. Execution of the automated test suite.

**CI workflow:** `.github/workflows/bash-analyzer.yml`

## Skills Demonstrated

- Bash scripting fundamentals
- Variables and command substitution
- Functions and reusable code
- Conditional statements
- Input validation
- File searching and filtering
- Command pipelines
- Output redirection
- Automated testing
- Static code analysis
- Git and GitHub
- CI/CD fundamentals

## Future Enhancements

- Add command-line options for report customization.
- Support additional file filtering options.
- Improve storage reporting to calculate the size of eligible files only.
- Expand automated test coverage.
- Add additional security and quality checks to the CI pipeline.

## Screenshots

### Bash Directory Analyzer Output
![Bash Directory Analyzer Output](screenshots/bash-analyzer-output.png)

### GitHub Actions CI Pipeline
![GitHub Actions CI Success](screenshots/bash-analyzer-ci-success.png)

## Author

Developed as part of my DevSecOps Engineering Portfolio.

GitHub: [@stashag](https://github.com/stashag)


