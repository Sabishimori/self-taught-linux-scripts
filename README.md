# Self-Taught Linux Scripts

A small collection of Bash scripts written while self-learning Linux system administration basics. Each script focuses on a common sysadmin task: checking system health, rotating logs, and backing up files.

This is a **learning project** — the scripts are intentionally simple, meant to build fundamentals (shell syntax, common CLI tools, file operations, dates) before moving on to more advanced automation.

## Scripts

### `health_check.sh`
Prints a quick snapshot of system health:
- Disk usage (`df -h /`)
- Memory usage (`free -h`)
- CPU load average (`uptime`)

**Usage:**
```bash
./health_check.sh
```

### `simple_log_rotate.sh`
Rotates a log file by renaming the existing log with today's date and starting a fresh empty log in its place.

- Default log path: `/var/log/myapp.log` (edit the `LOG_FILE` variable to change it)

**Usage:**
```bash
./simple_log_rotate.sh
```

### `simple_backup.sh`
Backs up a folder into a dated `.tar.gz` archive.

- Default source: `/home/user/documents`
- Default backup destination: `/home/user/backups`
- Edit `SOURCE_DIR` and `BACKUP_DIR` to match your setup

**Usage:**
```bash
./simple_backup.sh
```

## Setup

Make the scripts executable before running:
```bash
chmod +x health_check.sh simple_log_rotate.sh simple_backup.sh
```

## Notes

- These scripts use hardcoded paths for simplicity — update the variables at the top of each file to match your environment before running.
- No external dependencies beyond standard Linux/Bash utilities (`df`, `free`, `uptime`, `tar`, `mv`, `touch`).

## Author

[Sagar Srinivasan (Sabishimori)](https://github.com/Sabishimori)
