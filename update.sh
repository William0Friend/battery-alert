#!/usr/bin/env bash
set -e
echo "🔁 Updating and restarting battery-alert..."
make uninstall || true
make install
systemctl --user restart battery-alert.service
echo "✅ Reloaded battery-alert."

