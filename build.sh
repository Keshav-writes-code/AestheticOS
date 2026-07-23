#!/bin/bash
set -e

echo "Downloading antiX Core base ISO..."
wget -q -O antix-base.iso "https://sourceforge.net/projects/antix-linux/files/Final/antiX-26/antiX-26_x64-core.iso/download"

echo "Extracting ISO and Squashfs..."
mkdir -p extract squashfs-root
# Use 7z or mount to extract the ISO contents
7z x antix-base.iso -oextract
# Extract the filesystem
unsquashfs -d squashfs-root extract/antiX/linuxfs

echo "Applying custom modifications (chroot)..."
# Copy your custom configs, scripts, or dotfiles into squashfs-root/
# Use chroot to install packages:
# sudo chroot squashfs-root /bin/bash -c "apt update && apt install -y my-custom-packages"

echo "Rebuilding Squashfs..."
rm extract/antiX/linuxfs
mksquashfs squashfs-root extract/antiX/linuxfs -comp xz

echo "Rebuilding bootable ISO..."
# Use xorriso to create the final ISO from the 'extract' directory
xorriso -as mkisofs -r -V "MY_DISTRO" ... -o output/my-custom-distro.iso extract/
