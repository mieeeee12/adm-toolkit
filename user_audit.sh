#!/bin/bash
echo "Logged in users:"
who
echo "All users:"
cut -d: -f1 /etc/passwd
