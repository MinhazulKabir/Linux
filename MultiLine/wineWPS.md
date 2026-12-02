# WPS Office & WineHQ Modern Setup and Fixes

Updated commands for fixing **WPS Office** removable-drive permissions and installing **WineHQ** cleanly on modern Ubuntu (`22.04`, `24.04 LTS`, `26.04 LTS`), Linux Mint, and Debian-based systems.

---

## 1. WPS Office: Fix External / USB Drive Access (`removable-media`)

Sandboxed **Snap** and **Flatpak** packages block external drives (`/media`, `/run/media`) by default.

### Snap Package (`wps-office` / `wps-2019-snap`)

```bash
# Check installed WPS Snap name and current interface connections
snap list | grep -i wps
snap connections wps-office

# Grant removable-media permission
sudo snap connect wps-office:removable-media :removable-media

# If you are using the older wps-2019-snap package:
sudo snap connect wps-2019-snap:removable-media :removable-media

# Verify the slot is connected
snap connections wps-office
```

### Flatpak Package (`com.wps.Office` / `cn.wps.linux`)

```bash
# Allow access to external drives mounted under /media and /run/media
flatpak override --user --filesystem=/run/media --filesystem=/media com.wps.Office

# Or for the cn.wps.linux variant:
flatpak override --user --filesystem=/run/media --filesystem=/media cn.wps.linux
```

---

## 2. WineHQ: Modern Installation (Ubuntu 22.04 / 24.04 / 26.04 & Linux Mint)

> `apt-key` is deprecated and removed in modern Ubuntu/Debian releases. Use `/etc/apt/keyrings/` with official `.sources` files instead.

```bash
# 1. Enable 32-bit architecture (required by many Windows apps)
sudo dpkg --add-architecture i386
sudo apt update

# 2. Create the keyrings directory and download the WineHQ signing key
sudo mkdir -pm755 /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/winehq-archive.key https://dl.winehq.org/wine-builds/winehq.key

# 3. Add the official WineHQ .sources file matching your Ubuntu codename
#    (Works on Ubuntu and derivatives like Linux Mint by checking UBUNTU_CODENAME)
CODENAME=$(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
sudo wget -NP /etc/apt/sources.list.d/ "https://dl.winehq.org/wine-builds/ubuntu/dists/${CODENAME}/winehq-${CODENAME}.sources"

# 4. Refresh APT and install WineHQ Stable
sudo apt update
sudo apt install --install-recommends -y winehq-stable

# 5. Verify installation and initialize ~/.wine configuration
wine --version
winecfg
```

### Optional: Install `winetricks` for Windows Fonts & Runtimes

```bash
sudo apt install -y winetricks
```
