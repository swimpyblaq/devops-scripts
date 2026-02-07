#!/bin/bash

echo "===== Health Check Report: $(date) =====" >> /home/chima/health.log

echo "CPU Load:" >> /home/chima/health.log
uptime >> /home/chima/health.log

echo "Memory Usage:" >> /home/chima/health.log
free -m >> /home/chima/health.log

echo "Disk Usage:" >> /home/chima/health.log
df -h >> /home/chima/health.log

echo "Nginx Status:" >> /home/chima/health.log
systemctl is-active nginx >> /home/chima/health.log

echo "Open Ports:" >> /home/chima/health.log
ss -tulnp >> /home/chima/health.log

echo "========================================" >> /home/chima/health.log
echo "" >> /home/chima/health.log
