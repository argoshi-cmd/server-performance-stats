#!/bin/bash

echo "=============================="
echo "SERVER PERFORMANCE STATS"
echo "Date: $(date)"
echo "Hostname: $(hostname)"
echo "=============================="

echo
echo "CPU Usage:"
top -bn1 | grep "Cpu(s)" | awk '{print "User:"$2"%  System:"$4"%  Idle:"$8"%"}'

echo
echo "Memory Usage:"
free -h | awk '/Mem:/ {t=$2; u=$3; f=$4; p=(u/t)*100; printf("Total:%s  Used:%s  Free:%s  Used:%.2f%%\n", t,u,f,p)}'

echo
echo "Disk Usage:"
df -h --total | grep total | awk '{print "Total:"$2"  Used:"$3"  Free:"$4"  Used:"$5}'

echo
echo "Top 5 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

echo
echo "Top 5 Processes by Memory:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6
