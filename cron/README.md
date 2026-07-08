# Cron Job Scheduling

`crontab.txt` is an exported crontab showing how the scripts in this repo can be automated on a schedule.

## Jobs explained

| Schedule | Cron expression | Job | Why |
|---|---|---|---|
| Nightly at 2 AM | `0 2 * * *` | `simple_backup.sh` | Off-peak hours, before the day's work starts, minimal disruption |
| Weekly, Sunday 3 AM | `0 3 * * 0` | `simple_log_rotate.sh` | Logs don't need daily rotation for a low-traffic personal setup; weekly keeps file count manageable |
| Every 6 hours | `0 */6 * * *` | `health_check.sh` | Frequent enough to catch disk/memory issues early, without spamming logs |

## Reading cron syntax

```
* * * * *  command
│ │ │ │ │
│ │ │ │ └── day of week (0–6, Sunday=0)
│ │ │ └──── month (1–12)
│ │ └────── day of month (1–31)
│ └──────── hour (0–23)
└────────── minute (0–59)
```

## Installing this crontab

```bash
crontab cron/crontab.txt
```

## Checking active jobs

```bash
crontab -l
```

## Notes

- Every job redirects output (`>> ... 2>&1`) to a log file — cron jobs run silently by default, and without this you'd never see errors.
- Paths are absolute (`/home/user/scripts/...`) because cron doesn't use your normal shell's `$PATH` or working directory.
