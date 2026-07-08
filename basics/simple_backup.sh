#!/bin/bash
# simple_backup.sh - backs up a folder into a dated tar.gz file

SOURCE_DIR="/home/user/documents"      # folder you want to back up
BACKUP_DIR="/home/user/backups"        # where backups will be stored
DATE=$(date +%Y-%m-%d)                 # today's date, e.g. 2026-07-05

mkdir -p "$BACKUP_DIR"                 # create backup folder if it doesn't exist

tar -czf "$BACKUP_DIR/backup_$DATE.tar.gz" "$SOURCE_DIR"

echo "Backup completed: backup_$DATE.tar.gz"
