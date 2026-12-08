#!/bin/bash
# Practical 1 - Linux Installation/Configuration, GCC and Makefile
# Name: Divjot Kaur | Roll No: 2610990249

# ---------- Part (a): Configuration after installation ----------
sudo apt update
sudo apt upgrade -y
sudo apt install build-essential git vim -y
sudo hostnamectl set-hostname ubuntu
sudo timedatectl set-timezone Asia/Kolkata

# Check installed distribution and system details
hostnamectl
cat /etc/os-release

# Customisation: add an alias and test it
echo "alias ll='ls -alF'" >> ~/.bashrc
source ~/.bashrc
ls -alF ~          # same output as: ll
# sudo apt install gnome-tweaks -y   # optional extra customisation tool

# ---------- Part (b): GCC ----------
gcc --version
make --version
gcc Practical_1.c          # creates a.out
./a.out
gcc -Wall -o hello Practical_1.c
./hello

# ---------- Part (c): Time stamping ----------
touch File2.txt
stat File2.txt
touch -a -t 200010192015.16 File2.txt
touch -m -t 202210181920.10 File2.txt
stat File2.txt

# ---------- Part (c): Makefile ----------
cd makefile_project
make          # builds hello
make          # make: Nothing to be done for 'all'.
./hello
make clean    # removes the executable
