# VirtualBox Lab Setup

Documentation of a personal home-lab setup used for hands-on Linux practice, isolated from the host machine using VirtualBox.

## Why a VM lab

Practicing system administration — user management, permissions, service configuration, even deliberately breaking things to learn troubleshooting — carries real risk on a host OS. A VM lab gives a disposable, resettable environment: mistakes cost nothing, and snapshots make experimentation safe.

## Setup

**Hypervisor:** Oracle VirtualBox

**Guest OS used:**
- Ubuntu Server (LTS) — primary environment for scripting, cron, systemd, and permissions practice
- Fedora Server — used to compare RHEL-family tooling (`dnf` vs `apt`, `/var/log/secure` vs `/var/log/auth.log`, SELinux basics vs AppArmor)

**Typical VM specs:**
- 2 vCPUs
- 2–4 GB RAM
- 20 GB dynamically allocated disk
- Enough to run real workloads without taxing the host machine

## Networking

- **NAT** for general internet access (package installs, updates)
- **Host-only adapter** added when practicing multi-VM setups (e.g., simulating a client/server pair) so VMs can talk to each other without exposing them to the wider network

## Snapshot workflow

1. Install the OS and get to a clean baseline (updates applied, SSH enabled)
2. Take a snapshot immediately: `Machine → Take Snapshot → "clean-baseline"`
3. Before trying something risky (e.g., editing `/etc/fstab`, testing a firewall rule, breaking permissions on purpose to practice fixing them), take another snapshot
4. If something goes wrong beyond quick recovery, restore to the last snapshot instead of reinstalling from scratch

This snapshot habit turned out to be the single most useful part of the lab — it removed the fear of experimenting, which is where most of the actual learning happened.

## What the lab was used for

- Testing every script in this repository before relying on them anywhere real
- Practicing user/group/permission scenarios (see `../user-permissions/`)
- Setting up and testing systemd services and timers (see `../systemd/`)
- Scheduling and observing cron jobs (see `../cron/`)
- Deliberately generating log entries (failed logins, killed services) to test the log analyzer (see `../log-analysis/`)

## Lessons learned

- Snapshots before risky changes are non-negotiable — saved multiple full reinstalls
- Host-only networking is worth learning early if you ever want to practice multi-machine scenarios (e.g., a simple client-server setup)
- Comparing Ubuntu and Fedora side by side made the *underlying concepts* (permissions, processes, services) click faster than sticking to one distro, since the concepts stayed the same even when the exact commands differed
