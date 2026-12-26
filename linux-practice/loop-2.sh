#!/bin/bash
for file in linux-practice/*.sh
do
  lines=$(wc -l < "$file")
  echo "$file has $lines lines"
done

