#!/bin/bash

echo "================================"
echo "     SYSTEM HEALTH MONITOR"
echo "================================"

# CPU Usage
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100-$8}')
echo "CPU Usage: $CPU%"

if (( $(echo "$CPU > 80" | bc -l) )); then
    echo "ALERT: High CPU Usage!"
else
    echo "CPU Status: Normal"
fi

# Memory Usage
MEM=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')
echo "Memory Usage: $MEM%"

if [ "$MEM" -gt 80 ]; then
    echo "ALERT: High Memory Usage!"
else
    echo "Memory Status: Normal"
fi

# Disk Usage
DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk Usage: $DISK%"

if [ "$DISK" -gt 80 ]; then
    echo "ALERT: High Disk Usage!"
else
    echo "Disk Status: Normal"
fi

# Running Processes
PROCESS=$(ps -e --no-headers | wc -l)
echo "Running Processes: $PROCESS"

if [ "$PROCESS" -gt 300 ]; then
    echo "ALERT: Too Many Running Processes!"
else
    echo "Process Status: Normal"
fi

echo "================================"
echo "Monitoring Completed!"