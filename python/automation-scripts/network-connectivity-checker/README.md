# Python Network Connectivity Checker

## Project Overview

I created a Python script that checks whether a website or server is reachable by attempting to establish a TCP connection on port 443.

The script allows users to enter a hostname and displays whether the connection was successful or failed. It also handles common connection errors and validates user input.

## Features

- Accepts a website or hostname from user input.
- Checks connectivity using TCP port 443.
- Uses a 5-second connection timeout.
- Identifies hostname resolution errors.
- Handles connection timeouts and other network errors.
- Validates blank user input.
- Displays connection results in the terminal.

## Technologies Used

- Python 3
- Python Socket Module
- VS Code
- macOS

## How to Run

1. Clone this repository.
2. Navigate to the project folder:

   `cd python/automation-scripts/network-connectivity-checker`

3. Run the script:

   `python3 network_checker.py`

4. Enter a website or hostname when prompted.

## Example Output

**Successful connection:**

```text
Enter a website or hostname: yahoo.com

Checking connectivity to yahoo.com...
SUCCESS: yahoo.com is reachable!
```

**Failed connection:**

```text
Enter a website or hostname: this.name

Checking connectivity to this.name...
Unable to resolve hostname.
FAILED: Unable to reach this.name.
```

## Python Concepts Demonstrated

- Importing built-in Python modules
- Variables and data types
- Functions and reusable code
- Type hints
- User input and input validation
- Conditional statements
- Exception handling
- Context managers
- Main function and program entry point

## Automated Testing

I added automated unit tests using Python's built-in `unittest` framework to verify the network checker's behavior.

The tests cover:

- Successful network connections.
- Hostname resolution failures.
- Connection timeouts.

I also used `unittest.mock` to simulate network responses and errors, allowing the tests to run without relying on an actual network connection.

### Run the Tests

From the project directory, run:

```bash
python3 -m unittest discover -s tests -v
```

### Test Results

All three automated tests passed successfully.

The tests verify that the script returns the expected results for successful connections and common network failures.

## Project Purpose

This project was created to practice Python fundamentals and develop a basic network automation tool. It demonstrates how Python can be used to check network connectivity and handle common connection errors.

## Future Improvements

- Check multiple websites or servers.
- Measure connection response times.
- Allow users to specify different ports.
- Export connectivity results to a CSV report.
- Add automated unit tests.

**Note:** This script checks TCP connectivity on port 443. It does not validate HTTPS certificates or verify that a website's application is functioning correctly.