#!/bin/bash
SERVICE=$1
if ! systemctl is-active --quiet $SERVICE; then
  echo "Restarting $SERVICE..."
  systemctl restart $SERVICE
fi
