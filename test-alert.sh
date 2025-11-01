#!/usr/bin/env bash
set -e

LEVEL=${1:-5}
echo "⚡ Simulating low-battery alert at ${LEVEL}%..."

~/.local/bin/battery-alert.sh <<EOF
$LEVEL
EOF

