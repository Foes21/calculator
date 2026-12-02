#!/bin/bash
set -e
cd -- "$(dirname -- "$0")"
echo "=== Calculator Quality Gate==="
# This executes all original and new calculator tests
python3 -m pytest -v
echo "Quality Gate Passed"
