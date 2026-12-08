#!/bin/bash
# Practical 6 - Linux Memory Management Commands and System Calls
# Name: Divjot Kaur | Roll No: 2610990249

# 1. free
free
free -h
free -m
free -t
free -h -s 2 -c 3

# 2. vmstat
vmstat
vmstat 1 5

# 3. malloc() and sbrk()
gcc -Wall -o memory Practical_6.c
./memory

# 4. Memory used by processes
ps -eo pid,user,%mem,rss,comm --sort=-%mem | head
grep -E "VmSize|VmRSS|VmData|VmStk" /proc/self/status
head -5 /proc/meminfo
