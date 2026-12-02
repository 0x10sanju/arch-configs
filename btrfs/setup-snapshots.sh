#!/usr/bin/env bash
set -e

ini=/etc/snap-pac.ini
if ! grep -q '^snapshot = False' "$ini"; then
    if grep -q '^\[root\]' "$ini"; then
        sudo sed -i '/^\[root\]/a snapshot = False' "$ini"
    else
        printf '\n[root]\nsnapshot = False\n' | sudo tee -a "$ini" > /dev/null
    fi
fi

sudo pacman -S --needed --noconfirm inotify-tools
sudo grub-mkconfig -o /boot/grub/grub.cfg
sudo systemctl enable grub-btrfsd
sudo systemctl restart grub-btrfsd
sleep 5
systemctl is-active grub-btrfsd
sudo snapper -c root list

