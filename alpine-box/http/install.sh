#!/bin/sh
set -eu

# Run only on the live ISO, before the first boot from the virtual disk.
mirror=https://dl-cdn.alpinelinux.org/alpine/v3.23
printf '%s\n' "$mirror/main" "$mirror/community" > /etc/apk/repositories
apk add --no-cache bash openssh sudo
rc-update add sshd default

passwd -l root
adduser -D -s /bin/bash vagrant
echo 'vagrant:vagrant' | chpasswd
mkdir -p /etc/sudoers.d
echo 'vagrant ALL=(ALL) NOPASSWD: ALL' > /etc/sudoers.d/vagrant
chmod 0440 /etc/sudoers.d/vagrant
lbu include /home/vagrant

ERASE_DISKS=/dev/sda setup-disk -m sys -s 0 /dev/sda
reboot
