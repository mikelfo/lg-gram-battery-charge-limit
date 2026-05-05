# lg-gram-battery-charge-limit

A systemd service that sets the battery charge limit to 80% on LG Gram laptops running Linux, and restores it automatically on every boot: including after an ungraceful shutdown or battery depletion.

## Why

Charging lithium batteries to 100% consistently degrades capacity over time. The LG Gram exposes a `battery_care_limit` sysfs interface via the `lg-laptop` kernel module. Writing to it caps the charge level, but the value resets to 100% after every reboot unless explicitly restored.

This service restores the limit at boot via systemd, before the user session starts.

## Requirements

- LG Gram laptop
- Linux kernel with `lg-laptop` module (included in mainline since 5.10)
- systemd
- Tested on Ubuntu 24.04 LTS

Verify your system exposes the interface before installing:

```bash
cat /sys/devices/platform/lg-laptop/battery_care_limit
```

## Install

```bash
git clone https://github.com/<your-username>/lg-gram-battery-charge-limit.git
cd lg-gram-battery-charge-limit
chmod +x install.sh
./install.sh
```

## Verify

```bash
systemctl status battery-charge-limit.service
cat /sys/devices/platform/lg-laptop/battery_care_limit
```

The service status should show `active (exited)`.

## Change the limit

Edit `/etc/systemd/system/battery-charge-limit.service` and update the value in `ExecStart`, then reload:

```bash
sudo systemctl daemon-reload
sudo systemctl restart battery-charge-limit.service
```

## Uninstall
To disable this service:

```bash
sudo systemctl disable --now battery-charge-limit.service
sudo rm /etc/systemd/system/battery-charge-limit.service
sudo systemctl daemon-reload
```
To remove completely form your system, first disable, then delete this repo from your laptop.
