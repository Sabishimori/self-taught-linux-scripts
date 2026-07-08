# System Resource Monitoring

`resource_report.sh` combines three classic Linux monitoring tools — `top`, `df`, and `du` — into one readable snapshot report.

## What it covers

1. **CPU** — top 5 processes by CPU usage, captured via `top -b -n1` (batch mode, single snapshot, so it doesn't hang waiting for a live refresh like interactive `top` does)
2. **Memory** — full breakdown via `free -h` (used, free, cached, swap)
3. **Disk usage per filesystem** — via `df -h`, showing size/used/available/percent per mounted volume
4. **Largest directories** — via `du -sh */ | sort -rh`, defaulting to your home directory, or pass a path as an argument

## Why batch mode for `top`

Interactive `top` refreshes continuously and expects a live terminal — it doesn't work well inside a script. `top -b -n1` runs once and exits, which is exactly what a report needs.

## Usage

```bash
chmod +x resource_report.sh

# Check largest directories in $HOME (default)
./resource_report.sh

# Or point it at a specific path
./resource_report.sh /var/log
```

## Practical use

Run this before/after a task that might consume disk or memory (e.g., a build process or a backup job) to see the before/after delta. It's also a reasonable starting point to extend into a scheduled report (via the `systemd` or `cron` setups elsewhere in this repo) that emails or logs resource usage over time.
