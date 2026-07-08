# Log Analysis

`log_analyzer.sh` scans common Linux system logs and summarizes the kinds of entries you'd actually want to notice — without having to manually scroll through thousands of lines.

## What it checks

1. **Failed login attempts** — from `/var/log/auth.log` (Debian/Ubuntu) or `/var/log/secure` (RHEL/Fedora). Useful for spotting brute-force attempts or a mistyped password loop.
2. **Recent service failures** — via `journalctl -p err`, showing anything systemd logged at "error" priority or above.
3. **Disk / I/O errors** — greps `syslog` (or the kernel ring buffer via `journalctl -k`) for lines mentioning disk, I/O, or drive identifiers (`sda`, `nvme`, `ata`) alongside error/fail keywords.

## Why this matters for troubleshooting

Most beginner mistakes come from not knowing *where* to look first when something's wrong. This script encodes a basic triage order: security (logins) → services (what's crashing) → hardware (is the disk actually failing). Running it gives a fast first read on system health beyond just "is it on."

## Usage

```bash
chmod +x log_analyzer.sh
sudo ./log_analyzer.sh
```

`sudo` is needed because auth logs are typically root-readable only.

## Example output shape

```
--- Failed Login Attempts ---
Jul 08 02:14:33 host sshd[1234]: Failed password for invalid user admin from 1.2.3.4

--- Recent Service Failures ---
Jul 08 01:00:02 host systemd[1]: myapp.service: Main process exited, code=exited, status=1/FAILURE

--- Disk / I/O Errors ---
(none found)
```

## Extending it

This is a starting point — real-world versions of this idea (like `logwatch` or `fail2ban`) do much more, including automated alerting and IP banning. A natural next step would be piping this script's output into an email or Slack webhook.
