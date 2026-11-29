#!/bin/bash
set -e

# Set password root dari variable Railway (default: root123)
ROOT_PASS="${ROOT_PASSWORD:-root123}"
echo "root:${ROOT_PASS}" | chpasswd

# Generate SSH host key biar sshd mau jalan
ssh-keygen -A

# Jalankan SSH server di foreground
exec /usr/sbin/sshd -D -e
