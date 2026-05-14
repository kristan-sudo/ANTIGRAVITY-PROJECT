#!/bin/bash
# run-sast.sh
# Black-box helper script to run basic static analysis based on detected files.
# Usage: ./run-sast.sh

echo "Starting automated security checks..."
mkdir -p .tmp

if [ -f "package.json" ]; then
    echo "Node.js detected. Running npm audit..."
    npm audit --json > .tmp/sast-npm.json || true
    echo "npm audit complete."
fi

if [ -f "requirements.txt" ]; then
    echo "Python detected. Checking pip-audit..."
    if command -v pip-audit &> /dev/null; then
        pip-audit --format=json > .tmp/sast-pip.json || true
        echo "pip-audit complete."
    else
        echo "pip-audit not installed. Skipping Python SAST."
    fi
fi

echo "SAST execution finished. Results saved to .tmp/"
