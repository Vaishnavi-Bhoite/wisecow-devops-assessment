
#!/bin/bash

echo "System Health Report"
echo "--------------------"
date

# checking cpu usage
cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
echo "CPU Usage: $cpu%"

if (( $(echo "$cpu > 80" | bc -l) )); then
    echo "Warning: CPU usage is high"
fi

# checking memory
memory=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')
echo "Memory Usage: $memory%"

if [ "$memory" -gt 80 ]; then
    echo "Warning: Memory usage is high"
fi

# checking disk space
disk=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk Usage: $disk%"

if [ "$disk" -gt 80 ]; then
    echo "Warning: Disk space is running low"
fi

# checking running processes
process=$(ps -e --no-headers | wc -l)
echo "Running Processes: $process"

if [ "$process" -gt 300 ]; then
    echo "Warning: Too many processes are running"
fi

echo "--------------------"
echo "Health check completed"
