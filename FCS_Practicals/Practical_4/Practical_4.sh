#!/bin/bash
# Practical 4 - Basic and User Status Commands
# Name: Divjot Kaur | Roll No: 2610990249

whoami
id
id -u
id -g
uname -a
uname -r
uname -s
uptime
uptime -p
date
date +"%d-%m-%Y"
tty
who
who -a
who -b
hostname
hostname -I
help cd
history 5
free -h
free -m
cal
cal 12 2026
sudo whoami        # prints root
sudo apt update
clear

# Interactive / not executed (explained with syntax):
# man ls            # opens manual page, press q to quit
# su - username     # switch user (needs that user's password)
# sudo reboot       # restarts the system
# history -c        # clears the history
