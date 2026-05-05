#!/bin/bash
# Disables and removes the battery-charge-limit systemd service.
# The battery charge limit will reset to 100% on next reboot.

set -e
cd "$(dirname "$0")"

SERVICE=battery-charge-limit.service
TARGET=/etc/systemd/system/$SERVICE

if [ ! -f "$TARGET" ]; then
    echo "ERROR: $TARGET not found. Is the service installed?"
    exit 1
fi

echo "Stopping and disabling $SERVICE..."
sudo systemctl disable --now "$SERVICE" || true

echo "Removing $TARGET..."
sudo rm "$TARGET"
sudo systemctl daemon-reload

echo "Done. Battery charge limit will reset to 100% on next reboot."
