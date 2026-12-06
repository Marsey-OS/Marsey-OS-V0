# Marsey OS 🐾

Debian 13 (trixie) + a stripped-down KDE Plasma desktop, built into a bootable ISO with `live-build`.

## Build
```
sudo ./build.sh        # on Debian/Ubuntu, or inside a privileged debian:trixie container
```
Needs ~15 GB free disk and an internet connection. Output: `marsey-os-amd64.hybrid.iso`.
**This tree has not been built yet** (it was written without network access). Expect to fix a few
small things on the first run: check `build.log`, and test the ISO in a VM (QEMU or VirtualBox, 2 GB RAM, EFI on) before any real PC.

## Check these before the first build
- The three key URLs in `build.sh` (Mullvad, VSCodium, Proton VPN) and the repo lines in `config/archives/`.
- Package names in `config/package-lists/marsey.list.chroot` (Debian renames things between releases).
- Mullvad's DNS addresses in `config/includes.chroot/etc/systemd/resolved.conf.d/marsey-dot.conf`.
- The Calamares module files: run the installer in the VM and confirm the live auto-login file is removed afterwards.

## What's where
| Thing | File |
|---|---|
| Installed apps | `config/package-lists/marsey.list.chroot` |
| Third-party repos (Mullvad, Proton VPN, VSCodium) | `config/archives/` + `build.sh` |
| Debloat, firewall, AppArmor, Flathub | `config/hooks/live/` |
| Hardening (sysctl, kernel args, MAC randomisation, DNS-over-TLS, Firefox policy) | `config/includes.chroot/etc/` |
| Orange wallpaper + cat, white bottom panel | `usr/share/marsey/layout.js`, `marsey-first-login` |
| 2-minute installer (Language → Keyboard → Disk → Name+Password) | `etc/calamares/` |
| `cat update / install / open / remove / search / drivers` | `usr/local/bin/marsey-cat` |
| Purrtection Antivirus (ClamAV GUI) | `usr/local/bin/purrtection` |

## Setup in about 2 minutes
There is no online account or sign-up. The installer only asks for language, keyboard, disk (erase + optional
encryption) and a name/password. Typing the answers takes under 2 minutes; copying files to disk takes a few
more, depending on the drive. The installer never contacts a server.

## Known limits
- **Kernel:** stock Debian Linux kernel with hardened boot options. A custom-built kernel is a later step.
- **Nvidia:** run `cat drivers` after install (needs internet). AMD works out of the box.
- **"Meow Key":** it's the Super/Windows key and opens the launcher. KDE still prints "Meta" in its own menus.
- **Panel:** Breeze Light gives a near-white panel; pure white needs a small custom Plasma theme.
- **Kitty store:** KDE Discover with Flathub. Branding it fully (icon, name) is still to do.
- **Optional installs:** `cat install steam | discord | spotify` (these apps have their own telemetry).
- **DNS-over-TLS** is strict: captive-portal Wi-Fi (cafés, hotels) may need it switched off temporarily.
- **RAM:** idle target is roughly 1.0–1.5 GB. ClamAV runs only when you scan (no always-on daemon, which would use ~1 GB).
