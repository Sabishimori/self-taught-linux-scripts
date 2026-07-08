#!/bin/bash
# simple_log_rotate.sh - renames a log file with today's date and starts a fresh one

LOG_FILE="/var/log/myapp.log"
DATE=$(date +%Y-%m-%d)

if [ -f "$LOG_FILE" ]; then
    mv "$LOG_FILE" "$LOG_FILE.$DATE"    # rename old log
    touch "$LOG_FILE"                   # create a new empty log file
    echo "Log rotated: $LOG_FILE.$DATE"
else
    echo "No log file found."
fi
