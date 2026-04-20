#!/bin/bash
# =============================================
# PROJECT: System Health Monitor
# AUTHOR: Balaji Nikkam
# GitHub: balajinikkam-cloud
# PURPOSE: Monitor CPU, Memory and Disk usage
#          Simulates real L1/L2 support tasks
# =============================================

LOG_FILE="$HOME/health_monitor/health_log.txt"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "============================================" | tee -a $LOG_FILE
echo "Health Check: $DATE" | tee -a $LOG_FILE
echo "============================================" | tee -a $LOG_FILE

# CPU USAGE
CPU=$(top -l 1 | grep "CPU usage" | awk '{print $3}' | tr -d '%')
echo "CPU Usage: $CPU%" | tee -a $LOG_FILE
if (( $(echo "$CPU > 80" | bc -l) )); then
    echo "⚠️  ALERT: CPU usage is HIGH!" | tee -a $LOG_FILE
fi

# MEMORY USAGE
TOTAL_MB=$(sysctl hw.memsize | awk '{printf "%d", $2/1024/1024}')
USED_MB=$(vm_stat | awk '/Pages active/ {printf "%d", $3*4096/1024/1024}')
echo "Memory Usage: ${USED_MB} MB / ${TOTAL_MB} MB" | tee -a $LOG_FILE
if [ "$USED_MB" -gt "$((TOTAL_MB * 75 / 100))" ]; then
    echo "⚠️  ALERT: Memory usage is HIGH!" | tee -a $LOG_FILE
fi

# DISK USAGE
DISK=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk Usage: $DISK%" | tee -a $LOG_FILE
if [ "$DISK" -gt 90 ]; then
    echo "⚠️  ALERT: Disk space is CRITICAL!" | tee -a $LOG_FILE
fi

echo "✅ Health check complete!" | tee -a $LOG_FILE
echo "" | tee -a $LOG_FILE
