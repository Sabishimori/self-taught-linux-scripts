# Self-Taught Linux Scripts

A collection of Bash scripts, systemd/cron configs, and documentation written while self-learning Linux system administration fundamentals. Everything here was built and tested in a personal VirtualBox home-lab environment.

This is a **learning project** — the goal is to demonstrate hands-on practice with core sysadmin concepts: process/service control, permissions, automation, and basic troubleshooting.

## Structure

| Folder / File | Covers |
|---|---|
| `health_check.sh` | Basic system health snapshot (disk, memory, CPU load) |
| `simple_log_rotate.sh` | Manual log rotation |
| `simple_backup.sh` | Folder backup into a dated `.tar.gz` |
| `user-permissions/` | User & group management, file permissions (`chmod`, `chown`, setgid) |
| `systemd/` | Running a script as a managed `systemd` service + timer (modern cron alternative) |
| `cron/` | Scheduled task automation via `crontab` |
| `log-analysis/` | Scanning system logs for failed logins, service failures, disk errors |
| `resource-monitor/` | Combined CPU/memory/disk snapshot report (`top`, `df`, `du`) |
| `docs/virtualbox-lab-setup.md` | How the practice lab environment was built and used |

Each folder has its own `README.md` explaining what the script does, why it's built that way, and how to run it.

## Setup

Make any script executable before running:
```bash
chmod +x <script-name>.sh
```

## Notes

- Scripts use hardcoded example paths for simplicity — update variables at the top of each file to match your environment.
- No external dependencies beyond standard Linux/Bash utilities (`df`, `free`, `uptime`, `tar`, `mv`, `touch`, `top`, `du`, `systemctl`, `journalctl`).
- Tested on Ubuntu Server and Fedora Server inside VirtualBox.

## Author

[Sagar Srinivasan (Sabishimori)](https://github.com/Sabishimori)
