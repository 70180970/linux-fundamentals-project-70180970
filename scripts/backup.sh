#!/bin/bash
# Creates a timestamped backup of site/ and keeps only the last 3 backups

SOURCE_DIR="$HOME/linux-fundamentals-project-70180970/site"
BACKUP_DIR="$HOME/backups"
TIMESTAMP=$(date "+%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/site_backup_$TIMESTAMP.tar.gz"

if [ ! -d "$SOURCE_DIR" ]; then
  echo "Error: Source directory $SOURCE_DIR not found." >&2
  exit 1
fi

mkdir -p "$BACKUP_DIR"

if tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" .; then
  ls -1t "$BACKUP_DIR"/site_backup_*.tar.gz 2>/dev/null | tail -n +4 | xargs -r rm --
  echo "Backup created: $BACKUP_FILE"
  exit 0
else
  echo "Error: Backup failed." >&2
  exit 1
fi
