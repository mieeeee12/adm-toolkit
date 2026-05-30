#!/bin/bash
PORT=$1
ss -tuln | grep :$PORT && echo "Port $PORT is open" || echo "Port $PORT is closed"
