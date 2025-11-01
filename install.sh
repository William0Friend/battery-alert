#!/usr/bin/env bash
set -e

echo "🔧 Installing battery-alert..."

# Install dependencies if missing
if ! command -v acpi &>/dev/null; then
  if command -v dnf &>/dev/null; then
    sudo dnf install -y acpi
  elif command -v apt &>/dev/null; then
    sudo apt update && sudo apt install -y acpi
  fi
fi

# Install via make
make install

echo "✅ battery-alert installed and running."
systemctl --user status battery-alert.service --no-pager

