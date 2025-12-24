#!/bin/bash
# PostgreSQL Backup Script
# Creates PostgreSQL database dumps

DB_USER=${1:-"postgres"}
DB_NAME=${2:-"all"}
BACKUP_DIR=${3:-"/backup/postgresql"}
DATE=$(date +%Y%m%d_%H%M%S)

echo "=== PostgreSQL Backup ==="
echo "Database: $DB_NAME"
echo "Backup directory: $BACKUP_DIR"
echo ""

# Create backup directory
mkdir -p "$BACKUP_DIR"

export PGPASSWORD=$(sudo -u "$DB_USER" psql -t -c "SELECT passwd FROM pg_shadow WHERE usename = '$DB_USER';" 2>/dev/null | tr -d ' ')

if [ "$DB_NAME" = "all" ]; then
    # Backup all databases
    sudo -u "$DB_USER" pg_dumpall > "$BACKUP_DIR/all_databases_$DATE.sql"
    echo "All databases backed up to: $BACKUP_DIR/all_databases_$DATE.sql"
else
    # Backup specific database
    sudo -u "$DB_USER" pg_dump "$DB_NAME" > "$BACKUP_DIR/${DB_NAME}_$DATE.sql"
    echo "Database $DB_NAME backed up to: $BACKUP_DIR/${DB_NAME}_$DATE.sql"
fi

# Compress backup
gzip "$BACKUP_DIR"/*.sql
echo "Backup compressed"

echo "PostgreSQL backup completed"
