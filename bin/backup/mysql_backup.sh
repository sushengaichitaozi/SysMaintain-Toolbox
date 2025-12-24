#!/bin/bash
# MySQL Backup Script
# Creates MySQL database dumps

DB_USER=${1:-"root"}
DB_PASS=${2:-""}
DB_NAME=${3:-"all"}
BACKUP_DIR=${4:-"/backup/mysql"}
DATE=$(date +%Y%m%d_%H%M%S)

echo "=== MySQL Backup ==="
echo "Database: $DB_NAME"
echo "Backup directory: $BACKUP_DIR"
echo ""

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Set MySQL credentials
MYSQL_CMD="mysql -u$DB_USER"
if [ -n "$DB_PASS" ]; then
    MYSQL_CMD="$MYSQL_CMD -p$DB_PASS"
fi

# Set mysqldump credentials
MYSQLDUMP_CMD="mysqldump -u$DB_USER"
if [ -n "$DB_PASS" ]; then
    MYSQLDUMP_CMD="$MYSQLDUMP_CMD -p$DB_PASS"
fi

if [ "$DB_NAME" = "all" ]; then
    # Backup all databases
    $MYSQLDUMP_CMD --all-databases > "$BACKUP_DIR/all_databases_$DATE.sql"
    echo "All databases backed up to: $BACKUP_DIR/all_databases_$DATE.sql"
else
    # Backup specific database
    $MYSQLDUMP_CMD "$DB_NAME" > "$BACKUP_DIR/${DB_NAME}_$DATE.sql"
    echo "Database $DB_NAME backed up to: $BACKUP_DIR/${DB_NAME}_$DATE.sql"
fi

# Compress backup
gzip "$BACKUP_DIR"/*.sql
echo "Backup compressed"

echo "MySQL backup completed"
