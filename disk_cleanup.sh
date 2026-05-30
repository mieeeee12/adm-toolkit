#!/bin/bash
LOG_DIR="/var/log"
echo "Cleaning logs older than 7 days..."
find $LOG_DIR -type f -mtime +7 -exec rm -f {} \;
