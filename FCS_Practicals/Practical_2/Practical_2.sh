#!/bin/bash
# Practical 2 - Basic Commands of Linux OS: Navigation, File Manipulation and Viewing
# Name: Divjot Kaur | Roll No: 2610990249

# ---------- 1. Navigation ----------
pwd
ls
ls -l
ls -a
ls -lh
ls -R
ls -lt
cd ..
pwd
cd ~
pwd
cd -
cd /
pwd
cd ~

# ---------- 2. File manipulation ----------
echo "This is file a" > a.txt
cp a.txt b.txt
mkdir -p docs
mv b.txt docs/c.txt
rm a.txt
ls -l docs
type ls

# ---------- 3. Viewing ----------
cat docs/c.txt
cat -n docs/c.txt
head -n 5 /etc/passwd
tail -n 5 /etc/passwd
wc -l /etc/passwd
# less /etc/passwd     # interactive: Space = next page, b = back, /word = search, q = quit

# ---------- 4. whereis and whatis ----------
whatis ls
whatis cp
whatis mv
whereis ls
whereis gcc
