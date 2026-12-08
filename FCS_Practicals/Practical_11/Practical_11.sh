#!/bin/bash
# Practical 11 - Creating and Configuring a Cloud-Based Virtual Machine and Performing Basic Linux Operations
# Name: Divjot Kaur | Roll No: 2610990249

# ---------- On your own computer ----------
# chmod 400 mykey.pem
# ssh -i mykey.pem ubuntu@<public-ip-address>

# ---------- On the cloud VM (after login) ----------
# System details
cat /etc/os-release
uname -r
lscpu | head -n 15
free -h
df -h

# Files and directories
mkdir -p cloudlab/docs
cd cloudlab
echo "Hello from the cloud VM" > hello.txt
cat hello.txt
cp hello.txt docs/
ls -l docs
mv docs/hello.txt docs/copy.txt
ls -l docs
rm docs/copy.txt
cd ..
rm -r cloudlab

# Stop or terminate the instance from the AWS console after the experiment.
