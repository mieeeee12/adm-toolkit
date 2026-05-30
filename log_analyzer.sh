#!/bin/bash
LOG_FILE=$1
grep -i error $LOG_FILE | sort | uniq -c | sort -nr | head
