# 🔋 Battery Alert (systemd-native)

A cross-distro, zero-dependency low-battery alert daemon that shows a **large banner notification** and terminal broadcast using only built-in Linux tools.

---

## ✨ Features
- Works on Fedora, Ubuntu, Debian, Arch, etc.
- Uses only `bash`, `systemd`, `notify-send`, and `wall`
- Alerts at 5%, 4%, 3%, 2%, 1% (configurable)
- No GUI dependencies (works in DEs or TTY)
- Auto-starts on login

---

## 🛠 Installation
```bash
make install


Most systems already include notify-send and wall.
Optionally install acpi if not present:

sudo dnf install acpi -y    # Fedora
sudo apt install acpi -y    # Debian/Ubuntu

battery-alert/
├── battery-alert.sh
├── battery-alert.service
├── battery-alert.timer
├── Makefile
└── README.md

