#!/bin/bash

# Create log directory locally
mkdir -p ./logs/verifier 2>/dev/null || true

# Select log output directory
LOG_DIR="./logs/verifier"
if [ -w "/logs/verifier" ]; then
    LOG_DIR="/logs/verifier"
fi

# Run pytest on the test outputs
if python3 -m pytest tests/test_outputs.py; then
    echo 1 > "$LOG_DIR/reward.txt"
    echo "Tests Passed! Reward 1.0 written to $LOG_DIR/reward.txt"
else
    echo 0 > "$LOG_DIR/reward.txt"
    echo "Tests Failed! Reward 0 written to $LOG_DIR/reward.txt"
fi
