# Linux for Everyone

A complete, modern **Linux Command Mastery Guide**, practical desktop/developer setup recipes, working helper scripts, and curated reference PDFs & Docs — organized so anyone from a complete beginner to an experienced developer can learn and get real work done on Linux.

---

## Table of Contents

- [Repository Structure (Docs, PDFs & Scripts)](#repository-structure-docs-pdfs--scripts)
- [How Linux Commands Work](#how-linux-commands-work)
- [1. Navigation & Directory Management](#1-navigation--directory-management)
- [2. Files, Links & Safe Operations](#2-files-links--safe-operations)
- [3. Viewing, Searching & Text Processing](#3-viewing-searching--text-processing)
- [4. Permissions & Ownership](#4-permissions--ownership)
- [5. Users, Groups & Firewall](#5-users-groups--firewall)
- [6. Package Management (APT, Snap, Flatpak & Other Distros)](#6-package-management-apt-snap-flatpak--other-distros)
- [7. System Maintenance & Everyday Software Setup](#7-system-maintenance--everyday-software-setup)
- [8. Processes, Background Jobs & Systemd Services](#8-processes-background-jobs--systemd-services)
- [9. System Info, Disk, Memory & Hardware](#9-system-info-disk-memory--hardware)
- [10. Archives & Compression](#10-archives--compression)
- [11. Networking, SSH & File Transfers](#11-networking-ssh--file-transfers)
- [12. Scripting, Automation, Python, Docker & Git](#12-scripting-automation-python-docker--git)
- [13. Classic vs Modern Linux Tools](#13-classic-vs-modern-linux-tools)
- [Golden Safety Rules](#golden-safety-rules)

---

## Repository Structure (Docs, PDFs & Scripts)

| Folder / File | Type | Description |
| :--- | :--- | :--- |
| [`README.md`](./README.md) | Guide | Complete modern Linux command reference & repository documentation (this file) |
| [`BasicLinuxCMD/UbuntuCommandsShakeel.pdf`](./BasicLinuxCMD/UbuntuCommandsShakeel.pdf) | PDF | 5-page quick Ubuntu/Linux command cheat sheet |
| [`BasicLinuxCMD/JavaTpoint.pdf`](./BasicLinuxCMD/JavaTpoint.pdf) | PDF | Top 50 Linux commands with terminal screenshots |
| [`BasicLinuxCMD/JavaTpoint.doc`](./BasicLinuxCMD/JavaTpoint.doc) | Doc | Word version of the Top 50 Linux commands reference |
| [`Git/gitCommand.md`](./Git/gitCommand.md) | Markdown | Modern Git & GitHub command cheat sheet (`switch`, `restore`, `rebase`, `gh`) |
| [`Git/GIT.pdf`](./Git/GIT.pdf) | PDF | Step-by-step Git & GitHub beginner tutorial (**Bengali**) |
| [`Git/GIT.doc`](./Git/GIT.doc) | Doc | Editable Word version of the Bengali Git guide |
| [`BanglaAvro/README.md`](./BanglaAvro/README.md) | Guide | Modern Bangla typing guide (`ibus-avro`, `OpenBangla`, Bengali fonts) |
| [`BanglaAvro/Avro-Deepin.sh`](./BanglaAvro/Avro-Deepin.sh) | Script | Automated Bangla Avro + font setup script for Ubuntu / Debian / Deepin |
| [`BanglaAvro/avro_2.0-1_all.deb`](./BanglaAvro/avro_2.0-1_all.deb) | Package | Offline `.deb` fallback package for IBus Avro |
| [`MultiLine/wineWPS.md`](./MultiLine/wineWPS.md) | Guide | Modern WineHQ repository setup (`/etc/apt/keyrings/`) & WPS Office drive fixes |
| [`MultiLine/Cyberpunk-GRUB-Theme-main/`](./MultiLine/Cyberpunk-GRUB-Theme-main/README.md) | Theme | Cyberpunk 2077 GRUB2 bootloader theme & fixed [`install.sh`](./MultiLine/Cyberpunk-GRUB-Theme-main/install.sh) |
| [`LinuxO/Linux Basic Command.docx`](./LinuxO/Linux%20Basic%20Command.docx) | Docx | Original personal command notes (modernized inside this README) |
| [`LinuxO/Here is a full 100 course .pdf`](./LinuxO/Here%20is%20a%20full%20100%20course%20.pdf) | PDF | Curated collection of 100 online course links |
| [`LinuxO/Here is a full 100 course .docx`](./LinuxO/Here%20is%20a%20full%20100%20course%20.docx) | Docx | Editable Word version of the 100 course links |

---

## How Linux Commands Work

1. **Case-sensitive:** `Desktop` and `desktop` are completely different names in Linux.
2. **Structure:** `command [options] [arguments]` (for example: `ls -lah ~/Downloads`).
3. **Important paths:**
   - `/` = Root of the entire filesystem
   - `~` or `$HOME` = Your personal home directory (`/home/<username>`)
   - `.` = Current directory
   - `..` = Parent directory
4. **Built-in help anytime:**
   ```bash
   command --help     # Quick usage summary
   man command        # Official manual page (press q to quit)
   tldr command       # Short, practical examples (if tldr/tealdeer is installed)
   ```

### Essential Terminal Shortcuts

| Shortcut | Action |
| :--- | :--- |
| `Ctrl + Alt + T` | Open a new terminal window (Ubuntu/GNOME) |
| `Tab` | Auto-complete command, filename, or folder path |
| `Ctrl + C` | Stop/cancel the currently running command |
| `Ctrl + Z` | Pause the running foreground command (`fg` to resume, `bg` to run in background) |
| `Ctrl + D` | Close shell / send End-of-File (`EOF`) |
| `Ctrl + L` | Clear the terminal screen (same as `clear`) |
| `Ctrl + R` | Search previous command history interactively |
| `Ctrl + A` / `Ctrl + E` | Jump cursor to start / end of the line |
| `Ctrl + W` / `Ctrl + U` | Delete previous word / delete entire line before cursor |
| `!!` / `!$` | Repeat last command / reuse last argument of previous command |

### Pipes, Redirection & Chaining

```bash
cmd1 | cmd2           # Send output of cmd1 as input into cmd2
cmd > file.txt        # Write standard output to file (overwrites existing file)
cmd >> file.txt       # Append standard output to end of file
cmd 2> error.log      # Save error output only
cmd > all.log 2>&1    # Save both normal output and errors together
cmd1 && cmd2          # Run cmd2 ONLY if cmd1 succeeded
cmd1 || cmd2          # Run cmd2 ONLY if cmd1 failed
```

---

## 1. Navigation & Directory Management

| Command | Description | Example |
| :--- | :--- | :--- |
| `pwd` | Print current working directory | `pwd` |
| `ls` | List directory contents | `ls -lah` *(long format, hidden files, human sizes)* |
| `ls -lt` | List files sorted by newest modified first | `ls -lth` |
| `cd <dir>` | Change directory | `cd ~/Documents` · `cd ..` · `cd -` *(previous dir)* |
| `mkdir -p <path>` | Create directory (and missing parent folders) | `mkdir -p projects/linux/scripts` |
| `rmdir <dir>` | Remove an **empty** directory | `rmdir empty_folder` |
| `tree` | Display visual folder tree | `tree -L 2` *(limit depth to 2)* |

---

## 2. Files, Links & Safe Operations

```bash
# Create an empty file or update timestamp
touch notes.txt file1.txt file2.txt

# Copy files or entire folders (-r = recursive, -i = ask before overwrite)
cp source.txt backup.txt
cp -ri folder1/ folder2/

# Move or rename files and directories
mv old_name.txt new_name.txt
mv report.pdf ~/Documents/

# Remove files or folders (use -i for interactive confirmation!)
rm -i temp.txt
rm -rf old_folder/            # Force-deletes folder & contents permanently

# Create a symbolic link (shortcut)
ln -s /path/to/target /path/to/shortcut

# Inspect file type and metadata
file archive.tar.gz
stat README.md
```

---

## 3. Viewing, Searching & Text Processing

### Reading Files

```bash
cat file.txt                  # Print entire file
tac file.txt                  # Print file lines in reverse order
head -n 20 file.txt           # Show first 20 lines
tail -n 20 file.txt           # Show last 20 lines
tail -f /var/log/syslog       # Live-stream new lines as logs grow
less file.txt                 # Scrollable viewer (/ to search, n next, q quit)
```

### Searching Files & Text

```bash
# Search text inside files (-r recursive, -n line numbers, -i ignore case)
grep -rni "error" /var/log/

# Find files by name, type, size, or modified time
find . -type f -name "*.pdf"
find /var/log -type f -size +50M
find . -type f -mtime -7      # Modified in the last 7 days
```

### Transforming Text Streams

```bash
wc -l file.txt                # Count lines (-w words, -c bytes)
sort names.txt | uniq -c      # Sort lines and count unique entries
cut -d',' -f1,3 data.csv      # Extract columns 1 and 3 from comma-separated data
tr 'a-z' 'A-Z' < input.txt    # Convert lowercase to uppercase
sed 's/old/new/g' file.txt    # Preview text replacement (add -i to edit file in-place)
awk '{print $1, $3}' file.txt # Print column 1 and column 3
command | tee output.log      # Display output on screen AND save to a file
diff -u file1.txt file2.txt   # Compare differences between two files
```

### Terminal Text Editors

- **Beginner-friendly:** `nano filename.txt` (`Ctrl+O` Save, `Enter`, `Ctrl+X` Exit)
- **Power user:** `vim filename.txt` (`i` to insert, `Esc` then `:wq` to save & quit, `:q!` to quit without saving)

---

## 4. Permissions & Ownership

In `ls -l`, permissions look like `-rwxr-xr--`:
- **First char:** `-` (file), `d` (directory), `l` (symlink)
- **Next 9 chars:** `rwx` for **User (owner)**, **Group**, **Others** (`r=4`, `w=2`, `x=1`)

```bash
# Symbolic syntax (easy to read)
chmod +x script.sh            # Make script executable
chmod u+rw,go-w secret.txt    # Owner read/write, remove write for group/others

# Numeric (octal) syntax
chmod 755 script.sh           # rwxr-xr-x (standard for scripts & directories)
chmod 644 config.txt          # rw-r--r-- (standard for regular files)
chmod 600 ~/.ssh/id_ed25519   # rw------- (required for private SSH keys)

# Change owner and group
sudo chown user:group file.txt
sudo chown -R "$USER:$USER" ~/my_project/
```

---

## 5. Users, Groups & Firewall

```bash
whoami                        # Show current username
id                            # Show UID, GID, and group memberships
who                           # Show logged-in users
sudo <command>                # Run a single command with admin privileges
sudo -i                       # Open a root shell (use carefully; exit when done)

# User & group management
sudo adduser alice            # Interactive user creation (Ubuntu/Debian)
sudo useradd -m bob           # Low-level user creation with home directory
sudo passwd alice             # Set or change user password
sudo usermod -aG sudo,docker alice  # Add user to sudo and docker groups (-aG preserves existing groups!)
sudo groupadd developers      # Create a new group

# Simple Firewall (UFW on Ubuntu/Debian)
sudo ufw status verbose       # Check firewall status
sudo ufw allow OpenSSH        # Allow SSH before enabling firewall!
sudo ufw allow 80,443/tcp     # Allow HTTP & HTTPS
sudo ufw enable               # Enable firewall
```

---

## 6. Package Management (APT, Snap, Flatpak & Other Distros)

### Modern APT (Ubuntu, Debian, Linux Mint, Pop!_OS, Deepin)

> Prefer `apt` over legacy `apt-get` for interactive terminal usage; it includes a progress bar and cleaner output.

```bash
sudo apt update               # Refresh package index
sudo apt upgrade              # Upgrade installed packages
sudo apt full-upgrade         # Handle dependency changes cleanly (like dist-upgrade)
sudo apt install <pkg>        # Install a package
sudo apt install ./app.deb    # Install a local .deb AND auto-install its dependencies
sudo apt --fix-broken install # Repair broken dependencies
sudo apt remove <pkg>         # Uninstall package (keep config files)
sudo apt purge <pkg>          # Uninstall package AND delete config files
sudo apt autoremove --purge   # Remove unused dependencies and their configs
sudo apt clean                # Clear downloaded .deb cache to free disk space
apt search <keyword>          # Search available packages
apt show <pkg>                # Inspect package details & version
dpkg -l | grep <name>         # List installed Debian packages
```

### Modern Third-Party APT Repositories (No `apt-key`)

`apt-key` is deprecated and removed in modern Ubuntu/Debian. Always store keys in `/etc/apt/keyrings/` with `signed-by`:

```bash
sudo mkdir -pm755 /etc/apt/keyrings
curl -fsSL https://example.com/repo.gpg | sudo gpg --dearmor -o /etc/apt/keyrings/example.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/example.gpg] https://example.com/apt stable main" \
  | sudo tee /etc/apt/sources.list.d/example.list > /dev/null
sudo apt update
```

### Snap & Flatpak (Universal Linux Apps)

```bash
# Snap (built into Ubuntu)
snap list
sudo snap install code --classic     # Visual Studio Code
sudo snap install opera              # Opera browser
sudo snap refresh                    # Update all snaps
sudo snap remove <app>

# Flatpak (Flathub - recommended cross-distro desktop apps)
sudo apt install -y flatpak
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
flatpak install flathub org.libreoffice.LibreOffice
flatpak update
```

### Cross-Distro Quick Reference

| Task | Ubuntu / Debian (`apt`) | Fedora / RHEL (`dnf`) | Arch Linux (`pacman`) |
| :--- | :--- | :--- | :--- |
| Refresh & update | `sudo apt update && sudo apt upgrade` | `sudo dnf upgrade` | `sudo pacman -Syu` |
| Install package | `sudo apt install <pkg>` | `sudo dnf install <pkg>` | `sudo pacman -S <pkg>` |
| Remove package | `sudo apt remove <pkg>` | `sudo dnf remove <pkg>` | `sudo pacman -Rns <pkg>` |
| Search package | `apt search <term>` | `dnf search <term>` | `pacman -Ss <term>` |
| Clean cache | `sudo apt autoremove --purge && sudo apt clean` | `sudo dnf autoremove && sudo dnf clean all` | `sudo pacman -Sc` |

---

## 7. System Maintenance & Everyday Software Setup

Updated, safe replacements for all everyday desktop & development tasks:

### Full System Update & Safe Cleanup

```bash
sudo apt update && sudo apt full-upgrade -y && sudo apt autoremove --purge -y && sudo apt clean
```

> **Note on `/tmp`:** Avoid `sudo rm -rf /tmp/*` on a running desktop session — active X11/Wayland sockets and app lock files live inside `/tmp`. Rebooting or `systemd-tmpfiles` cleans `/tmp` safely.

### Everyday Apps & Desktop Tools (Ubuntu 24.04 / 26.04 LTS)

```bash
# Core dev & desktop essentials
sudo apt update
sudo apt install -y git curl wget build-essential python3 python3-pip python3-venv

# Latest Git PPA (Ubuntu)
sudo add-apt-repository -y ppa:git-core/ppa
sudo apt update && sudo apt install -y git

# LibreOffice & Media Codecs & Font Manager
sudo apt install -y libreoffice ubuntu-restricted-extras font-manager

# GNOME Customization (Ubuntu Desktop)
sudo apt install -y gnome-tweaks gnome-shell-extension-manager

# VirtualBox
sudo apt install -y virtualbox virtualbox-ext-pack

# Google Chrome (.deb downloaded from chrome.google.com)
wget -O /tmp/google-chrome.deb https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo apt install -y /tmp/google-chrome.deb

# Cisco Packet Tracer (after downloading the .deb from netacad.com into ~/Downloads)
sudo apt install -y ~/Downloads/PacketTracer_*.deb

# XAMPP (replace version with latest from apachefriends.org)
chmod +x ~/Downloads/xampp-linux-x64-*-installer.run
sudo ~/Downloads/xampp-linux-x64-*-installer.run
sudo /opt/lampp/lampp start
```

### Installing Custom Themes & Icons Safely

Prefer your user directory (`~/.local/share/`) when only your user needs them, or `/usr/share/` system-wide:

```bash
# Single-user (no sudo required)
mkdir -p ~/.local/share/icons ~/.local/share/themes
cp -r MyIconPack ~/.local/share/icons/
cp -r MyTheme ~/.local/share/themes/

# System-wide
sudo cp -r MyIconPack /usr/share/icons/
sudo cp -r MyTheme /usr/share/themes/
```

### GRUB Configuration (Safe Manual Method vs GRUB Customizer)

- **Recommended manual edit** (clean, reversible):
  ```bash
  sudo nano /etc/default/grub
  sudo update-grub
  ```
- **GRUB Customizer** (requires PPA on Ubuntu 24.04+):
  ```bash
  sudo add-apt-repository -y ppa:danielrichter2007/grub-customizer
  sudo apt update && sudo apt install -y grub-customizer
  ```
- **Cyberpunk GRUB2 Theme:** See [`MultiLine/Cyberpunk-GRUB-Theme-main/`](./MultiLine/Cyberpunk-GRUB-Theme-main/README.md).
- **Bangla Avro Typing:** See [`BanglaAvro/README.md`](./BanglaAvro/README.md).
- **WineHQ & WPS Office Fixes:** See [`MultiLine/wineWPS.md`](./MultiLine/wineWPS.md).

> **Tip:** Never edit files as `sudo gedit ...` — running GUI apps as root can break file ownership in `$HOME`. Use `sudoedit /path/to/file` or `sudo nano /path/to/file` instead.

---

## 8. Processes, Background Jobs & Systemd Services

```bash
# View running processes
ps aux | grep <name>          # Snapshot of processes matching <name>
pgrep -af <name>              # Find PID and full command of a process
top                           # Classic live monitor (press q to quit)
htop                          # Interactive process viewer (or btop)

# Stop or kill processes
kill <PID>                    # Polite termination signal (SIGTERM)
kill -9 <PID>                 # Force kill immediately (SIGKILL - last resort)
pkill -f <pattern>            # Terminate processes matching pattern

# Background jobs inside terminal
long_command &                # Start directly in background
jobs                          # List background/stopped jobs
fg %1                         # Bring job #1 to foreground
bg %1                         # Resume stopped job #1 in background
nohup command > out.log 2>&1 & # Keep running even after closing terminal

# Systemd Services & Logs (Ubuntu, Debian, Fedora, Arch)
sudo systemctl status nginx
sudo systemctl start nginx
sudo systemctl stop nginx
sudo systemctl restart nginx
sudo systemctl reload nginx   # Reload config without dropping connections
sudo systemctl enable --now nginx   # Start now AND enable on boot
sudo systemctl disable nginx
journalctl -u nginx -f        # Follow live logs for nginx service
journalctl -p err -b          # Show errors from current boot
```

---

## 9. System Info, Disk, Memory & Hardware

```bash
uname -a                      # Kernel version and architecture
cat /etc/os-release           # Distribution name and version
hostnamectl                   # Hostname, OS, kernel, and hardware info
uptime                        # System uptime and load averages
lscpu                         # CPU architecture and core count
free -h                       # RAM and swap usage (human-readable)
df -h                         # Disk space usage per mounted filesystem
du -sh * | sort -h            # Size of every file/folder in current directory
lsblk -f                      # List block devices, partitions, UUIDs, and filesystems
dmesg -T | tail -n 30         # Recent kernel & hardware messages
```

### Mounting Drives

```bash
sudo mkdir -p /mnt/usb
sudo mount /dev/sdb1 /mnt/usb
sudo umount /mnt/usb          # Always unmount before unplugging!
```

---

## 10. Archives & Compression

| Task | Command |
| :--- | :--- |
| Create `.tar.gz` archive | `tar -czvf archive.tar.gz folder/` |
| Extract `.tar.gz` archive | `tar -xzvf archive.tar.gz` |
| Extract to a specific directory | `tar -xzvf archive.tar.gz -C /target/path/` |
| List contents without extracting | `tar -tf archive.tar.gz` |
| Create / Extract `.tar.xz` | `tar -cJvf archive.tar.xz folder/` · `tar -xJvf archive.tar.xz` |
| Create / Extract `.zip` | `zip -r archive.zip folder/` · `unzip archive.zip` |
| Compress / Decompress `.gz` | `gzip file.txt` · `gunzip file.txt.gz` · `zcat file.txt.gz` |

---

## 11. Networking, SSH & File Transfers

```bash
# Network interfaces, routes & listening ports (modern replacements for ifconfig/netstat)
ip a                          # Show IP addresses (replaces ifconfig)
ip r                          # Show routing table and default gateway
ss -tulnp                     # Show open listening TCP/UDP ports & processes (replaces netstat)
nmcli device status           # Manage Wi-Fi / Ethernet via NetworkManager

# Diagnostics & DNS
ping -c 4 1.1.1.1             # Test connectivity (stop after 4 packets)
dig example.com +short        # Query DNS records
host example.com              # Simple DNS lookup
traceroute example.com        # Trace network hops (or mtr example.com)

# HTTP Requests & Downloads
curl -I https://example.com   # Check HTTP response headers
curl -fLO https://example.com/file.zip
wget -c https://example.com/large.iso   # Download (-c resumes interrupted downloads)

# SSH & Secure File Transfers
ssh-keygen -t ed25519 -C "you@example.com"     # Generate modern SSH keypair
ssh-copy-id user@server_ip                     # Copy public key for passwordless login
ssh user@server_ip                             # Connect to remote machine
scp file.txt user@server_ip:/home/user/        # Copy single file over SSH
rsync -avz --progress ./src/ user@server_ip:/backup/src/  # Fast incremental sync
```

---

## 12. Scripting, Automation, Python, Docker & Git

### Writing a Clean Bash Script

Create `hello.sh`:

```bash
#!/usr/bin/env bash
set -euo pipefail

name="${1:-World}"
echo "Hello, ${name}! Today is $(date '+%Y-%m-%d')."
```

Run it:

```bash
chmod +x hello.sh
./hello.sh Linux
```

### Scheduled Tasks (`cron`)

```bash
crontab -e                    # Edit your personal scheduled jobs
crontab -l                    # List current cron jobs
```

Cron format: `minute hour day-of-month month day-of-week command`

```cron
# Example: Run backup script every day at 02:30 AM
30 2 * * * /home/user/scripts/backup.sh >> /home/user/backup.log 2>&1
```

### Modern Python Environments (No System Conflict)

Modern Ubuntu/Debian block global `pip install` outside virtual environments (`PEP 668`). Use `venv`, `uv`, or Miniforge/Conda:

```bash
# Built-in virtual environment
python3 -m venv .venv
source .venv/bin/activate
pip install requests

# Ultra-fast modern Python package & version manager (uv)
curl -LsSf https://astral.sh/uv/install.sh | sh

# Conda / Miniforge (modern lightweight alternative to heavy Anaconda installers)
conda info
conda create -n py312 python=3.12 -y
conda activate py312
```

### Docker Essentials

```bash
docker ps                     # List running containers
docker images                 # List local images
docker run --rm -it ubuntu:24.04 bash   # Spin up a clean temporary Ubuntu shell
docker compose up -d          # Start multi-container services in background
docker compose logs -f        # Stream container logs
```

### Git & GitHub

Full modern Git cheat sheet: [`Git/gitCommand.md`](./Git/gitCommand.md) · Bengali PDF guide: [`Git/GIT.pdf`](./Git/GIT.pdf).

---

## 13. Classic vs Modern Linux Tools

| Classic Tool | Modern Built-in / Drop-in Alternative | Why Upgrade? |
| :--- | :--- | :--- |
| `ifconfig` | `ip a` / `ip link` | Built into `iproute2`, supports namespaces & modern networking |
| `netstat` | `ss -tulnp` | Much faster kernel socket inspection |
| `apt-get` | `apt` | Cleaner output, progress bar, unified syntax |
| `apt-key` | `/etc/apt/keyrings/` + `signed-by` | Scoped per-repo trust (`apt-key` is removed) |
| `service` | `systemctl` | Native `systemd` service & boot dependency control |
| `git checkout` | `git switch` / `git restore` | Safer separation of switching branches vs restoring files |
| `ls` | `eza` | Git status, icons, colors, tree view |
| `cat` | `bat` | Syntax highlighting, line numbers, Git diff markers |
| `grep` | `rg` (`ripgrep`) | Blazing fast, respects `.gitignore` automatically |
| `find` | `fd` | Intuitive syntax, colorized output, ignores `.git` by default |
| `top` | `btop` / `htop` | Interactive mouse/keyboard UI, CPU/RAM/disk/network graphs |
| `man` | `tldr` (`tealdeer`) | Practical, 10-second example summaries |

---

## Golden Safety Rules

1. **Double-check `rm -rf` paths** — especially with wildcards (`*`) or variables (`rm -rf "$DIR/"*`).
2. **Never run `sudo` on untrusted scripts** without reading them first (`less script.sh`).
3. **Avoid `sudo` with GUI applications** — it changes config file ownership in your home directory to `root`.
4. **Always back up config files before editing:** `sudo cp -a /etc/default/grub /etc/default/grub.bak`.
5. **Test destructive commands safely first** with `echo` or `--dry-run` (e.g., `rsync -avzn` before `rsync -avz`).
