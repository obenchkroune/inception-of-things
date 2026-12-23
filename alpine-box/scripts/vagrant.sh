#!/bin/sh
set -eu

# Vagrant replaces its public bootstrap key on the first `vagrant up`.
umask 077
mkdir -p "$HOME/.ssh"
echo 'ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIN1YdxBpNlzxDqfJyw/QKow1F+wvG9hXGoqiysfJOn5Y vagrant insecure public key' > "$HOME/.ssh/authorized_keys"
# Retire Packer's password while keeping the account unlocked for SSH.
echo "vagrant:$(cat /proc/sys/kernel/random/uuid)" | sudo chpasswd
sudo sed -i '1i PasswordAuthentication no' /etc/ssh/sshd_config
sudo rm -f /etc/ssh/ssh_host_*
