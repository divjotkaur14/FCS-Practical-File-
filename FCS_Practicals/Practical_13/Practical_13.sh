#!/bin/bash
# Practical 13 - System Performance Monitoring using top, htop, vmstat, iostat and free
# Name: Divjot Kaur | Roll No: 2610990249

# 1. top (batch mode, one snapshot)
top -b -n 1 | head -n 20
# top           # interactive: q quit, M memory sort, P CPU sort, k kill, 1 per-core, h help

# 2. htop
sudo apt install htop -y
# htop          # interactive: F3 search, F4 filter, F5 tree, F6 sort, F9 kill, F10 quit

# 3. vmstat and free
vmstat 1 5
free -h

# 4. iostat
sudo apt install sysstat -y
iostat
iostat -x 1 3
iostat -d -h

# 5. Disk usage and process monitoring
df -h
head -n 5 /proc/diskstats
ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head
uptime
