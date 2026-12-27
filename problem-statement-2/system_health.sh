
#!/bin/bash

# System Health Monitoring Script

CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

LOG_FILE="system_health.log"

echo "=================================="
echo "       SYSTEM HEALTH REPORT"
echo "=================================="

# Function to log alerts
log_alert() {
    echo "$(date): ALERT - $1" | tee -a "$LOG_FILE"
}

# Check CPU usage
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d. -f1)

echo "CPU Usage: ${CPU_USAGE}%"

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    log_alert "High CPU usage: ${CPU_USAGE}%"
else
    echo "CPU Status: NORMAL"
fi

# Check Memory usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

echo "Memory Usage: ${MEMORY_USAGE}%"

if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
    log_alert "High Memory usage: ${MEMORY_USAGE}%"
else
    echo "Memory Status: NORMAL"
fi

# Check Disk usage
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    log_alert "High Disk usage: ${DISK_USAGE}%"
else
    echo "Disk Status: NORMAL"
fi

# Display running processes
echo ""
echo "Top 5 Running Processes:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

echo ""
echo "Health check completed."
