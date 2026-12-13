#Calculator

A Python 3 calculator used from the Terminal, built step by step in SCCM4910.

## What it will do
It can either take an individual input, passing it through calculator.py, or a
set of inputs from a file, to be passed into batch_runner.py. In both cases, values
should be returned for correct calculations, and appropriate errors should be 
returned otherwise. The available operations are add, subtract, multiply and
divide.

## How to test it
Initialise environment with source /opt/python-venv/sccm-4910/bin/activate
Perform tests via execution of ./check.sh
Should return 19 successful passes
Exit status 0 means all passes successful, 1 indicates failure

## Required software
To execute the main program:
Python 3.11
To execute tests:
Pytest 9.1.1
To build images/container runs:
Python 3.12.3
Podman Engine 4.9.3
Ubuntu 24.04.3 LTS

## How to run it
To execute individual calculations:
Run: ./run.sh
Enter the first number, operator (+ - * /), then second number.
The program prints Result: followed by the answer.
Test case: '6', '*', '7' should output '42.0'

To execute a batch of inputs:
Run: python3 batch_runner.py data/(data input) (output file)
For example, python3 batch_runner.py data/normal.csv results.csv will take in the
contents of data/normal.csv, and output them to results.csv

To terminate: Ctrl + C

## Native testing/batch commands
To execute the tests:
Run: python3 -m pytest
This will execute the test functions present in the main calculator repository,
namely test_calculator.py and test_batch_calculator.py, which will test inputs 
directly to the main calculator and the batch calculator respectively.

## Enabling pre-commit hook
Installation Commands:
  - cp hooks/pre-commit .git/hooks/pre-commit
  - chmod +x .git/hooks/pre-commit
  - chmod +x check.sh
This will copy the hook to the appropriate folder, then grant executable permission
to both the hook itself and the checking script.s

## Container commands
To build container: podman build -t coursework:1.0.0 .
Image tag: coursework:1.0.0
To run: 
podman run --rm -v "(output location):/output" coursework:1.0.0 python3 
batch_runner.py (input file) /output/(output file)
For example:
podman run --rm -v "./evidence:/output" coursework:1.0.0 python3 
batch_runner.py data/mixed.csv /output/container-mixed-results.csv

## Smoke check commands
To run the smoke check:
podman run --rm -v "./data:/output" coursework:smoke python3 batch_runner.py 
data/smoke.csv /output/smoke-results.csv
To validate the results of the smoke check:
bash smoke.sh

## Release notes
These are the changes that have been made throughout the coursework implementation:
- process_calculation has been implemented alongside the provided scaffold files
to allow sets of inputs to be processed at once
- Test cases for both valid and invalid data have been provided for the batch calculator
- A pre-commit hook has been added to call the check script whenever a new commit
is made
- Podman is now used to create an image and container from which calculations 
can be simulated
- A smoke check for outputs from the calculator has been integrated as part of the
continuous integration workflow

## Coursework declarations
The following supplied files/directories have been used:
 - data/
 - batch_runner.py
 - test_batch_runner.py
 - EVIDENCE.md

AI has not been used during the development of coursework features.