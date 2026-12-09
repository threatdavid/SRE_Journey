#!/bin/bash

set -euo pipefail

F_DATE=$(date +%F)

FROM="$HOME/Dev/SRE_Journey"
TO="$HOME/.safe/SRE/$F_DATE"

BACKUP_LOG_PATH="$FROM"/backup.log

if mkdir -p "$TO"; then
    printf "Folder created at: %s\n" "$TO"
else
    printf "Error: Could not create directory: %s\n" "$TO"
    exit 1
fi

if cp -a "$FROM" "$TO"; then
    printf "Backup completed successfully %s\n" "$TO" >> "$BACKUP_LOG_PATH"
else
    printf "Error: Backup operation failed\n" >&2
    exit 1
fi

# We considered removing all files that haven't been modified in the past 72 h.
find "$HOME/.safe/SRE" -type d -mmin +4319 -delete

