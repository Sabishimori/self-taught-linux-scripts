# Basics

The first three scripts written for this project — simple, foundational tasks covering the most common sysadmin needs: checking system health, rotating logs, and backing up files.

## Scripts

### `health_check.sh`
Prints a quick snapshot of system health:
- Disk usage (`df -h /`)
- Memory usage (`free -h`)
- CPU load average (`uptime`)

```bash
./health_check.sh
```

### `simple_log_rotate.sh`
Rotates a log file by renaming the existing log with today's date and starting a fresh empty log in its place.

- Default log path: `/var/log/myapp.log` (edit the `LOG_FILE` variable to change it)

```bash
./simple_log_rotate.sh
```

### `simple_backup.sh`
Backs up a folder into a dated `.tar.gz` archive.

- Default source: `/home/user/documents`
- Default backup destination: `/home/user/backups`

```bash
./simple_backup.sh
```

## Setup

```bash
chmod +x health_check.sh simple_log_rotate.sh simple_backup.sh
```

## Where these get used elsewhere in the repo

- Scheduled via cron → see `../cron/`
- Scheduled via systemd timer → see `../systemd/`
- Tested inside the VirtualBox lab → see `../docs/virtualbox-lab-setup.md`
