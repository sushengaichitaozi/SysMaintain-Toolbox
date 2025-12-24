#!/bin/bash
# Incremental Backup Script
# Creates incremental backups using rsync

SOURCE=${1:-"/home"}
DEST=${2:-"/backup"}
LOG_FILE="/var/log/backup.log"

echo "=== Incremental Backup ==="
echo "Source: $SOURCE"
echo "Destination: $DEST"
echo "Log: $LOG_FILE"
echo ""

# Create destination if it doesn't exist
mkdir -p "$DEST"

# Create timestamp
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_DIR="$DEST/incremental_$TIMESTAMP"

echo "$(date): Starting backup of $SOURCE" >> "$LOG_FILE"

# Perform backup
rsync -av --delete \
    --link-dest="$DEST/latest" \
    "$SOURCE" "$BACKUP_DIR" 2>&1 | tee -a "$LOG_FILE"

# Update latest symlink
if [ -d "$DEST/latest" ]; then
    rm "$DEST/latest"
fi
ln -s "$BACKUP_DIR" "$DEST/latest"

echo "$(date): Backup completed" >> "$LOG_FILE"
echo ""
echo "Backup completed: $BACKUP_DIR"
