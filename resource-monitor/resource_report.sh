#!/bin/bash
# resource_report.sh - snapshot of CPU, memory, and disk usage
#
# Wraps top, df, and du into a single readable report.

echo "===== System Resource Report ====="
echo "Generated: $(date)"
echo ""

# ---- CPU snapshot (top, batch mode, 1 iteration) ----
echo "--- Top CPU-consuming processes ---"
top -b -n1 | head -n 12 | tail -n 7
echo ""

# ---- Memory usage ----
echo "--- Memory Usage ---"
free -h
echo ""

# ---- Disk usage per mounted filesystem ----
echo "--- Disk Usage (filesystems) ---"
df -h --output=source,size,used,avail,pcent,target 2>/dev/null || df -h
echo ""

# ---- Largest directories under a target path ----
TARGET_DIR="${1:-$HOME}"
echo "--- Top 5 Largest Directories in $TARGET_DIR ---"
du -sh "$TARGET_DIR"/*/ 2>/dev/null | sort -rh | head -n 5
echo ""

echo "===== End of Report ====="
