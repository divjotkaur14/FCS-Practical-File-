#!/bin/bash
# Practical 5 - Process Creation and Management using fork(), exec() and wait()
# Name: Divjot Kaur | Roll No: 2610990249

# Part A: fork() and wait()
gcc -Wall -o partA Practical_5_PartA.c
./partA

# Part B: exec()
gcc -Wall -o partB Practical_5_PartB.c
./partB

# Part C: process life cycle
gcc -Wall -o partC Practical_5_PartC.c
./partC

# Process states (STAT column)
sleep 100 &
ps -o pid,ppid,stat,cmd
kill %1
