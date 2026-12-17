#!/bin/bash
echo "=== Akash server health check ==="
date

USAGE=$(df / --output=pcent | tail -1 | tr -dc '0-9')
echo "Disk usage: $USAGE%"

if [ "$USAGE" -gt 50 ]; then
  echo "WARNING: disk is almost full!"
else
  echo "Disk is OK"
fi

echo "--- Memory ---"
free -h
echo "--- Top 3 CPU processes ---"
ps -eo pid,%cpu,%mem,comm --sort=-%cpu | head -4