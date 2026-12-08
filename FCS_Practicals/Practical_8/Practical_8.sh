#!/bin/bash
# Practical 8 - Basic Linux Command-Line Operations: File Management, Navigation, Viewing and Help
# Name: Divjot Kaur | Roll No: 2610990249

# 1. File management and navigation
mkdir -p workspace/data
cd workspace
pwd
touch notes.txt
echo "apple" > data/fruits.txt
echo "banana" >> data/fruits.txt
echo "mango" >> data/fruits.txt
echo "pineapple" >> data/fruits.txt
ls -l
ls -l data
cat data/fruits.txt
cat -n data/fruits.txt

# 2. Viewing and searching
head -n 2 data/fruits.txt
tail -n 2 data/fruits.txt
grep apple data/fruits.txt
grep -c a data/fruits.txt
grep -i APPLE data/fruits.txt
sort data/fruits.txt
wc -l data/fruits.txt
find . -name "*.txt"

# 3. Obtaining help
ls --help | head -n 10
help pwd
type ls
whatis grep
type cd
help history
# man grep     # interactive: Space = scroll, /word = search, q = quit
# info ls      # interactive GNU info page
