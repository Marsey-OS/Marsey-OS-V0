#!/usr/bin/env bash
# Build the Marsey OS ISO. Run on Debian/Ubuntu (or in a privileged debian:trixie container) as root.
set -euo pipefail
cd "$(dirname "$0")"
[ "$(id -u)" -eq 0 ] || { echo "Run with: sudo ./build.sh"; exit 1; }

apt-get update
apt-get install -y live-build debootstrap squashfs-tools xorriso curl ca-certificates

# --- fetch signing keys for the third-party repos (VERIFY these URLs before your first build) ---
KR=config/includes.chroot_before_packages/usr/share/keyrings
mkdir -p "$KR" config/includes.chroot/usr/share/keyrings
curl -fsSL https://repository.mullvad.net/deb/mullvad-keyring.asc                      -o "$KR/mullvad-keyring.asc"
curl -fsSL https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/raw/master/pub.gpg    -o "$KR/vscodium-archive-keyring.asc"
curl -fsSL https://repo.protonvpn.com/debian/public_key.asc                           -o "$KR/protonvpn-archive-keyring.asc"
cp "$KR"/* config/includes.chroot/usr/share/keyrings/   # keep them in the final system so updates keep working

lb clean --purge || true
lb config \
  --distribution trixie \
  --architectures amd64 \
  --linux-flavours amd64 \
  --binary-images iso-hybrid \
  --bootloaders "syslinux,grub-efi" \
  --archive-areas "main contrib non-free non-free-firmware" \
  --mirror-bootstrap https://deb.debian.org/debian/ \
  --mirror-binary https://deb.debian.org/debian/ \
  --security true --updates true \
  --apt-recommends false \
  --firmware-chroot true \
  --debian-installer none \
  --memtest none \
  --compression xz \
  --image-name marsey-os \
  --iso-application "Marsey OS" \
  --iso-volume "MARSEY_OS" \
  --bootappend-live "boot=live components quiet splash hostname=marsey-os slab_nomerge init_on_alloc=1 init_on_free=1 page_alloc.shuffle=1 randomize_kstack_offset=on vsyscall=none debugfs=off"

lb build 2>&1 | tee build.log
echo "Done. ISO: $(ls -1 *.iso)"
