#!/bin/bash

SERVERS="google.com github.com invalid-server-test.local"

for SERVER in $SERVERS; do
    # Ping once (-n 1 on Windows Git Bash) and hide noisy output
    ping -n 1 "$SERVER" > /dev/null 2>&1

    # Check the exit code ($?) of the ping command
    if [ $? -eq 0 ]; then
        echo "[UP]   $SERVER is reachable"
    else
        echo "[DOWN] $SERVER is NOT reachable!"
    fi
done
