#!/bin/bash
SRC=$1
DEST=$2
tar -czf $DEST/backup_$(date +%F).tar.gz $SRC
