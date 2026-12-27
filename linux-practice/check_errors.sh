#!/bin/bash
if grep -q 500 linux-practice/web.log
then
  echo "ALERT: server errors found"
  exit 1
fi
echo "All good"
exit 0
