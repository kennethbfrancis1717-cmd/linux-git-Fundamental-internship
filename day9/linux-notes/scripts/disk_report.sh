#!/bin/bash
# disk_report.sh - report disk usage and warn when it is high
THRESHOLD=80
USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk usage on /: ${USAGE}%"
if [ "$USAGE" -ge "$THRESHOLD" ]; then
    echo "WARNING: disk usage above ${THRESHOLD}%"
    exit 1
else
    echo "OK: disk usage is healthy"
fi
