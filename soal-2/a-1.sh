#!/bin/bash
# Membuat user sevima-adm1 sampai sevima-adm1300
# Masing-masing user: sudo access + password + SSH pubkey
USER_COUNT=1300
for i in $(seq 1 $USER_COUNT); do
  USERNAME="sevima-adm${i}"
  PASSWORD="w3bsite#${i}"
  # Buat user jika belum ada
  id "$USERNAME" &>/dev/null || useradd -m -s /bin/bash "$USERNAME"
  # Set password
  echo "${USERNAME}:${PASSWORD}" | chpasswd
  # Tambah ke group sudo
  usermod -aG sudo "$USERNAME"
  # Setup pubkey auth — generate RSA 4096-bit key pair
  mkdir -p /home/$USERNAME/.ssh
  ssh-keygen -t rsa -b 4096 -f /home/$USERNAME/.ssh/id_rsa -N "" -C "$USERNAME@sevima" 2>/dev/null
  cp /home/$USERNAME/.ssh/id_rsa.pub /home/$USERNAME/.ssh/authorized_keys
  chown -R $USERNAME:$USERNAME /home/$USERNAME/.ssh
  chmod 700 /home/$USERNAME/.ssh
  chmod 600 /home/$USERNAME/.ssh/authorized_keys
done
echo "Done: $USER_COUNT users created with sudo + pubkey"
