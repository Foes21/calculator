#Calculator

A Python 3 calculator used from the Terminal, built step by step in SCCM4910.
## What it will do
Add, subtract, multiply and divide two numbers; display the result.
## How to test it
Initialise environment with source /opt/python-venv/sccm-4910/bin/activate
Perform tests via execution of ./check.sh
Should return 5 successful passes
Exit status 0 means all passes successful, 1 indicates failure
## How to run it
Requirements: python3
Run: ./run.sh
Enter the first number, operator (+ - * /), then second number.
The program prints Result: followed by the answer.
Test case: '6', '*', '7' should output '42.0'
To terminate: Ctrl + C

## Enabling pre-commit hook
Installation Commands:
  - cp hooks/pre-commit .git/hooks/pre-commit
  - chmod +x .git/hooks/pre-commit
  - chmod +x check.sh
This will copy the hook to the appropriate folder, then grant executable permission
to both the hook itself and the checking script

## Container commands
To build container: podman build -t coursework:1.0.0 .
Image tag: coursework:1.0.0
To run: 
podman run --rm -v "(output location):/output" coursework:1.0.0 python3 
batch_runner.py (input file) /output/(output file)
For example:
podman run --rm -v "./evidence:/output" coursework:1.0.0 python3 
batch_runner.py data/mixed.csv /output/container-mixed-results.csv

## Coursework declarations
The following supplied files/directories have been used:
 - data/
 - batch_runner.py
 - test_batch_runner.py
 - EVIDENCE.md

AI has not been used during the development of coursework features.