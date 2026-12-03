#!/bin/bash
# Author: Naman Kataria
echo "=== Naman Kataria | Roll No: Tumhara Roll Number | $(date) ==="
echo "CPU Model: $(lscpu | grep 'Model name' | cut -d: -f2 | xargs)"
echo "CPU Cores: $(lscpu | grep '^CPU(s):' | awk '{print $2}')"
free -h | awk '/Mem:/ {print "Memory Total: "$2"  Used: "$3}'
echo "Top 3 processes by CPU:"
ps aux --sort=-%cpu | head -4 | awk '{print $1, $3"%", $11}'
echo "Report generated successfully."
