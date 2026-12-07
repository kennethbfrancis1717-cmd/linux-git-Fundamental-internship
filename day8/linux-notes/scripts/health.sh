#!/bin/bash
# health.sh - print a quick system health summary
echo "Date: $(date)"
echo "Uptime:"; uptime
echo "Disk:"; df -h /
echo "Memory:"; free -h
echo "Logged in users:"; who
