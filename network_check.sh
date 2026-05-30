#!/bin/bash
HOST=$1
ping -c 3 $HOST > /dev/null && echo "$HOST reachable" || echo "$HOST unreachable"
