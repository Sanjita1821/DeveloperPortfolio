#!/bin/bash
# Author: Sanjita Guha
# Roll No: 2601630019
# Date: $(date +%Y-%m-%d)

echo "===== SYSTEM INFORMATION REPORT ====="
echo "Name: Sanjita Guha"
echo "Roll No: 2601630019"
echo "Date: $(date)"
echo

echo "CPU Model:"
lscpu | awk -F: '/Model name/ {print $2; exit}'

echo "CPU Core Count: $(nproc)"
echo

echo "RAM Information:"
free -h | awk '/^Mem:/ {printf "Total RAM: %s\nUsed RAM: %s\n", $2, $3}'
echo

echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo
echo "Report generated successfully."
