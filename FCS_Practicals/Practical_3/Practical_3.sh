#!/bin/bash
# Practical 3 - Directory-Oriented Commands: cd, pwd, mkdir and rmdir
# Name: Divjot Kaur | Roll No: 2610990249

pwd
pwd -L
pwd -P

# Create directories
mkdir Practice
mkdir -v Notes
mkdir -m 755 Secure
mkdir -pv College/Sem1/OS
ls -l

# Navigate
cd College/Sem1/OS
pwd
cd ..
pwd
cd ~
pwd
cd -
cd ~

# Remove directories
rmdir -v Practice
rmdir -v Notes Secure
rmdir College              # Error: Directory not empty
rmdir -pv College/Sem1/OS  # removes OS, then empty parents Sem1 and College
ls -l
