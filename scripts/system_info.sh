#!/bin/bash

echo "===== CloudOps System Information ====="

echo "Hostname:"
hostname

echo "Operating System:"
uname -s

echo "CPU Cores:"
nproc

echo "Memory Usage:"
free -h

echo "Disk Usage:"
df -h /

echo "System Uptime:"
uptime
