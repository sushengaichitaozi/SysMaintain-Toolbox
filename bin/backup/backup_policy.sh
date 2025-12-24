#!/bin/bash
# Backup Policy Script
# Manage backup retention and policies

ACTION=${1:-"status"}
RETENTION_DAYS=${2:-30}
BACKUP_DIR=${3:-"/backup"}

echo "=== Backup Policy Manager ==="
echo "Action: $ACTION"
echo ""

case "$ACTION" in
    status)
        echo "Current backup status:"
        echo "Retention: $RETENTION_DAYS days"
        echo ""
        echo "Backup directories:"
        find "$BACKUP_DIR" -type d -name "*backup*" 2>/dev/null | while read dir; do
            echo "  $dir - $(du -sh "$dir" 2>/dev/null | cut -f1)"
        done
        ;;
    cleanup)
        echo "Cleaning up backups older than $RETENTION_DAYS days..."
        find "$BACKUP_DIR" -type d -name "*backup*" -mtime "+$RETENTION_DAYS" -exec rm -rf {} \; 2>/dev/null
        find "$BACKUP_DIR" -type f -name "*.sql.gz" -mtime "+$RETENTION_DAYS" -delete 2>/dev/null
        echo "Cleanup completed"
        ;;
    verify)
        echo "Verifying backup integrity..."
        find "$BACKUP_DIR" -name "*.sql.gz" 2>/dev/null | while read file; do
            if gzip -t "$file" 2>/dev/null; then
                echo "  ✓ $file"
            else
                echo "  ✗ $file (CORRUPT)"
            fi
        done
        echo "Verification completed"
        ;;
    *)
        echo "Usage: $0 {status|cleanup|verify} [retention_days] [backup_dir]"
        echo "  status - Show current backup status"
        echo "  cleanup - Remove old backups"
        echo "  verify - Check backup integrity"
        exit 1
        ;;
esac
