#!/bin/bash
echo "Searching for old log files..."
find . -name "*.log" -mtime +7
echo "Cleanup check complete."
