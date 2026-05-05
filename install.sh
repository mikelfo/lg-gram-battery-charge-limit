#!/bin/bash
# Installs and enables the battery-charge-limit systemd service.
# Tested on LG Gram with Ubuntu 24.04.

set -e

cd "$(dirname "$0")"

SERVICE=battery-charge-limit.service
TARGET=/etc/systemd/system/$SERVICE

if [ ! -f /sys/devices/platform/lg-laptop/battery_care_limit ]; then
    echo "ERROR: /sys/devices/platform/lg-laptop/battery_care_limit not found."
    echo "This service requires the lg-laptop kernel module. Are you on an LG Gram?"
    exit 1
fi

echo "Installing $SERVICE to $TARGET..."
sudo cp "$SERVICE" "$TARGET"
sudo systemctl daemon-reload
sudo systemctl enable "$SERVICE"
sudo systemctl start "$SERVICE"

LIMIT=$(cat /sys/devices/platform/lg-laptop/battery_care_limit)
echo "Done. Battery charge limit is now: ${LIMIT}%"
