#!/bin/bash
# Run on Debian 13:  sudo bash build-my-os.sh
set -e
[ "$(id -u)" = 0 ] || { echo "Run with sudo"; exit 1; }

apt-get update
apt-get install -y live-build

mkdir -p ~/my-os && cd ~/my-os
lb config \
  --distribution trixie \
  --architectures amd64 \
  --archive-areas "main contrib non-free-firmware" \
  --iso-volume "MyOS" \
  --bootappend-live "boot=live components locales=fa_IR.UTF-8 keyboard-layouts=us,ir timezone=Asia/Tehran"

cat > config/package-lists/myos.list.chroot <<'LIST'
task-xfce-desktop
locales-all
fonts-noto-core
firmware-linux
firmware-iwlwifi
firmware-realtek
network-manager-gnome
firefox-esr
firefox-esr-l10n-fa
chromium
chromium-l10n
ristretto
gnome-weather
gnome-calendar
gnome-software
vlc
calamares
calamares-settings-debian
LIST

lb build
echo "ISO ready: $(pwd)/live-image-amd64.hybrid.iso"
