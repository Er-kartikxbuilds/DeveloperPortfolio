#!/bin/bash
# Author: Kartik Jha

NAME="Kartik Jha"
ROLL_NO="N/A"

echo "=========================================="
echo "System Information Report"
echo "Name: $NAME | Roll No: $ROLL_NO"
echo "Date: $(date)"
echo "=========================================="

echo ""
echo "--- CPU Information ---"
if command -v lscpu >/dev/null 2>&1; then
  lscpu | grep -E "Model name|CPU\(s\):"
else
  echo "CPU Model: $(sysctl -n machdep.cpu.brand_string)"
  echo "CPU Cores: $(sysctl -n hw.ncpu)"
fi

echo ""
echo "--- Memory Usage ---"
if free -h >/dev/null 2>&1; then
  free -h | awk 'NR==1 || /Mem:/ {print $0}'
else
  MEM_TOTAL=$(sysctl -n hw.memsize | awk '{printf "%.2f GB", $1/1024/1024/1024}')
  PAGE_SIZE=$(vm_stat | awk '/page size of/ {print $8}')
  FREE_PAGES=$(vm_stat | awk '/Pages free:/ {gsub(/\./,"",$3); print $3}')
  FREE_MB=$(awk -v p="${FREE_PAGES:-0}" -v s="${PAGE_SIZE:-16384}" 'BEGIN {printf "%.2f MB", (p*s)/1024/1024}')
  echo "Total Memory: $MEM_TOTAL | Free Pages Memory: $FREE_MB"
fi

echo ""
echo "--- Top 3 Processes by CPU ---"
if ps aux --sort=-%cpu >/dev/null 2>&1; then
  ps aux --sort=-%cpu | head -n 4
else
  ps aux | sort -k 3 -nr | head -n 4
fi

echo ""
echo "Report generated successfully."
