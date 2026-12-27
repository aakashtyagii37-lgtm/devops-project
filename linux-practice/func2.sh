#!/bin/bash
check_disk() {
  echo "Checking disk for $1"
  df -h "$1" | tail -1
}
for folder in / /tmp /home
do
  check_disk "$folder"
done
