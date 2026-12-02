# Bangla Typing on Linux (Avro Phonetic & OpenBangla)

Modern instructions for setting up **Bangla (Avro Phonetic)** and **Bengali fonts** on Ubuntu, Debian, Linux Mint, Deepin, and other Debian-based distributions.

---

## Option 1: Install via APT (Recommended for Ubuntu / Debian)

On modern Ubuntu (`22.04+`, `24.04 LTS`, `26.04 LTS`) and Debian, `ibus-avro` is available directly in the official repositories:

```bash
sudo apt update
sudo apt install -y ibus-avro fonts-beng fonts-noto-core
im-config -n ibus
```

Then **log out and log back in**, open **Settings -> Keyboard -> Input Sources**, click **`+`**, and add **Bangla (Avro Phonetic)**.

---

## Option 2: Automated Setup Script (`Avro-Deepin.sh`)

For **Deepin**, older Debian derivatives, or automated installation of IBus + Bengali fonts + Avro Phonetic:

```bash
chmod +x Avro-Deepin.sh
./Avro-Deepin.sh
```

> **Important:** Run `./Avro-Deepin.sh` as your **normal desktop user (without `sudo`)**.
> The script calls `sudo` internally only for `apt-get`, so `im-config`, `dconf`, and user profile settings apply to your actual user session instead of `root`.

What the script does:
1. Installs `ibus`, `ibus-m17n`, `im-config`, `dconf-cli`, `fonts-beng`, and `fonts-noto-core`.
2. Installs `ibus-avro` from `apt` if available; otherwise downloads official `v2.1` (`avro_2.1-3_all.deb`) or falls back to the local [`avro_2.0-1_all.deb`](./avro_2.0-1_all.deb).
3. Configures `im-config -n ibus` and `dconf` IBus defaults (and `~/.xprofile` on X11 sessions).

---

## Option 3: OpenBangla Keyboard (Modern Feature-Rich Alternative)

If you want dictionary suggestions, autocorrect, and additional layouts (**Avro Phonetic**, **Probhat**, **Jatiya**), install **[OpenBangla Keyboard](https://openbangla.github.io/)**:

```bash
bash -c "$(wget -q https://raw.githubusercontent.com/OpenBangla/OpenBangla-Keyboard/master/tools/install.sh -O -)"
```

---

## Option 4: Offline `.deb` Installation

If you already have [`avro_2.0-1_all.deb`](./avro_2.0-1_all.deb) locally and want `apt` to resolve dependencies automatically:

```bash
sudo apt install ./avro_2.0-1_all.deb
```

---

## Troubleshooting

- **Bangla option doesn't appear or switching fails:** Run `ibus restart` or log out and back in.
- **Check active input method:** Run `im-config -m` (or `im-config` GUI) and ensure `ibus` is selected.
- **Broken characters / boxes (`□□□`):** Ensure Bengali fonts are installed and rebuild the font cache:
  ```bash
  sudo apt install -y fonts-beng fonts-noto-core
  fc-cache -fv
  ```
