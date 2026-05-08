#!/bin/bash

echo "================================="
echo "       EC2 Monitor Report        "
echo "================================="

echo ""
echo "Date:"
date

echo ""
echo "--- CPU Usage ---"
top -bn1 | grep "Cpu"

echo ""
echo "--- Memory Usage ---"
free -h

echo ""
echo "--- Disk Usage ---"
df -h

echo ""
echo "--- Running Services ---"
systemctl list-units --type=service --state=running

echo ""
echo "================================="
echo "         End of Report           "
echo "================================="
