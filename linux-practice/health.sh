#!/bin/bash
echo "=== Akash server health check ==="
date
echo "--- Disk ---"
df -h /
echo "--- Memory ---"
free -h
echo "--- Top 3 CPU processes ---"
ps aux --sort=-%cpu | head -4