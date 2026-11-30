#!/bin/bash
LOG_FILE="${1:-app.log}"
grep -i "error" "$LOG_FILE" | sort | uniq -c | sort -rn | head -5 > error_report.txt
cat error_report.txt
