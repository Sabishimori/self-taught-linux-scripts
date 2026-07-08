# systemd Service & Timer

This demonstrates running one of the existing scripts (`health_check.sh`) as a managed **systemd service**, scheduled with a **systemd timer** — the modern alternative to cron.

## Files

- `health-check.service` — defines *what* to run
- `health-check.timer` — defines *when* to run it (every hour)

## Why systemd timers over cron?

- Built-in logging via `journalctl` (no need to redirect output manually)
- Easy to see last-run status, next-run time, and failures with `systemctl status`
- Handles missed runs gracefully with `Persistent=true` (if the machine was off, it catches up on next boot)
- Dependency-aware (`After=network.target` ensures it waits for networking, if needed)

## Installation

```bash
# Copy the script to a standard system location
sudo cp ../basics/health_check.sh /usr/local/bin/health_check.sh
sudo chmod +x /usr/local/bin/health_check.sh

# Install the unit files
sudo cp health-check.service /etc/systemd/system/
sudo cp health-check.timer /etc/systemd/system/

# Reload systemd, then enable and start the timer
sudo systemctl daemon-reload
sudo systemctl enable --now health-check.timer
```

## Checking it

```bash
# See the timer is active and when it will next fire
systemctl list-timers health-check.timer

# Manually trigger the service once, to test
sudo systemctl start health-check.service

# View its output
journalctl -u health-check.service
```
