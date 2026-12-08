#!/bin/bash
# Practical 12 - Virtualization: Creating and Using a Virtual Machine
# Name: Divjot Kaur | Roll No: 2610990249

# ---------- On the HOST computer (VirtualBox command line) ----------
# Same steps as the VirtualBox wizard: create VM, 2048 MB RAM, 2 CPUs, 25 GB VDI disk, attach ISO
# VBoxManage createvm --name "Ubuntu" --ostype Ubuntu_64 --register
# VBoxManage modifyvm "Ubuntu" --memory 2048 --cpus 2
# VBoxManage createmedium disk --filename "Ubuntu.vdi" --size 25600 --variant Standard
# VBoxManage storagectl "Ubuntu" --name "SATA" --add sata --controller IntelAhci
# VBoxManage storageattach "Ubuntu" --storagectl "SATA" --port 0 --device 0 --type hdd --medium "Ubuntu.vdi"
# VBoxManage storageattach "Ubuntu" --storagectl "SATA" --port 1 --device 0 --type dvddrive --medium ubuntu.iso
# VBoxManage startvm "Ubuntu"
# VBoxManage list vms
# VBoxManage snapshot "Ubuntu" take "fresh-install"     # Machine > Take Snapshot

# ---------- Inside the GUEST (Ubuntu VM): verify virtualization ----------
systemd-detect-virt              # prints: oracle (VirtualBox)
hostnamectl                      # shows Virtualization: oracle
lscpu | grep -i hypervisor       # Hypervisor vendor: KVM / VirtualBox
sudo dmidecode -s system-product-name   # prints: VirtualBox
nproc                            # processors given to the VM
free -h                          # memory given to the VM
df -h /                          # virtual disk size

# Guest Additions (better screen, shared clipboard, shared folders)
sudo apt install build-essential dkms linux-headers-$(uname -r) -y
lsmod | grep -i vbox             # vboxguest / vboxsf modules after Guest Additions
