#!/usr/bin/env bash
# battery-alert.sh — systemd-based low battery banner using only built-in tools

THRESHOLDS=(5 4 3 2 1)   # Alert levels
CHECK_INTERVAL=60         # Seconds between checks

get_battery_level() {
  if command -v acpi >/dev/null 2>&1; then
    acpi -b | awk -F', ' '{print $2}' | tr -d '%'
  elif [[ -f /sys/class/power_supply/BAT0/capacity ]]; then
    cat /sys/class/power_supply/BAT0/capacity
  else
    echo 100
  fi
}

get_battery_status() {
  if command -v acpi >/dev/null 2>&1; then
    acpi -b | awk -F': ' '{print $2}' | cut -d',' -f1
  elif [[ -f /sys/class/power_supply/BAT0/status ]]; then
    cat /sys/class/power_supply/BAT0/status
  else
    echo "Unknown"
  fi
}

alert_banner() {
  local level=$1
  local msg="⚡ BATTERY CRITICAL: ${level}% ⚡
PLUG IN YOUR CHARGER IMMEDIATELY."
  if command -v notify-send >/dev/null 2>&1; then
    notify-send -u critical "⚡ LOW BATTERY ⚡" "$msg"
  fi
  wall "$msg"
}

while true; do
  LEVEL=$(get_battery_level)
  STATUS=$(get_battery_status)
  if [[ "$STATUS" == "Discharging" ]]; then
    for t in "${THRESHOLDS[@]}"; do
      if [[ "$LEVEL" -eq "$t" ]]; then
        alert_banner "$LEVEL"
      fi
    done
  fi
  sleep "$CHECK_INTERVAL"
done
