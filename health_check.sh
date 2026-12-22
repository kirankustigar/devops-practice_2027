#!/bin/bash

THRESHOLD=80

# $(NF-1) grabs the second-to-last column (85%), ignoring spaces in path names
USAGE=$(df -h / | awk 'NR==2 {print $(NF-1)}' | tr -d '%')

echo "Current Disk Usage: ${USAGE}%"

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is at ${USAGE}% (Threshold: ${THRESHOLD}%). Action required!"
else
    echo "OK: Disk usage is healthy at ${USAGE}%."
fi
