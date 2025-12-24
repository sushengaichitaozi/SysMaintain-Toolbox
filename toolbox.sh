#!/bin/bash
# SysMaintain-Toolbox Main Script
# System Administration Toolbox

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_FILE="$SCRIPT_DIR/config/toolbox.conf"

# Load configuration
if [ -f "$CONFIG_FILE" ]; then
    source "$CONFIG_FILE"
else
    echo "Warning: Configuration file not found at $CONFIG_FILE"
fi

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Helper functions
print_header() {
    echo -e "${BLUE}=== SysMaintain-Toolbox v${TOOLBOX_VERSION:-1.0.0} ===${NC}"
    echo ""
}

print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}⚠${NC} $1"
}

print_info() {
    echo -e "${BLUE}ℹ${NC} $1"
}

show_help() {
    print_header
    echo "Usage: $0 <category> <command> [options]"
    echo ""
    echo "Categories:"
    echo "  disk      - Disk management and monitoring"
    echo "  user      - User management and auditing"
    echo "  network   - Network monitoring and management"
    echo "  backup    - Backup and restore operations"
    echo ""
    echo "General:"
    echo "  help      - Show this help message"
    echo "  version   - Show version information"
    echo "  config    - Show configuration"
    echo ""
    echo "Examples:"
    echo "  $0 disk report              - Show disk usage report"
    echo "  $0 user audit              - Audit user permissions"
    echo "  $0 network monitor         - Monitor network connections"
    echo "  $0 backup mysql            - Backup MySQL databases"
}

show_version() {
    print_header
    echo "SysMaintain-Toolbox"
    echo "Version: ${TOOLBOX_VERSION:-1.0.0}"
    echo "Directory: $SCRIPT_DIR"
    echo ""
    echo "Built-in tools:"
    echo "  - Disk management (4 tools)"
    echo "  - User management (5 tools)"
    echo "  - Network monitoring (4 tools)"
    echo "  - Backup operations (5 tools)"
}

show_config() {
    print_header
    if [ -f "$CONFIG_FILE" ]; then
        echo "Configuration loaded from: $CONFIG_FILE"
        echo ""
        echo "Key settings:"
        echo "  Disk threshold: ${DISK_THRESHOLD:-80}%"
        echo "  Backup retention: ${BACKUP_RETENTION_DAYS:-30} days"
        echo "  Admin email: ${ADMIN_EMAIL:-admin@localhost}"
        echo "  Log directory: ${LOG_DIR:-/var/log/sysmaintain}"
    else
        print_error "Configuration file not found"
    fi
}

run_disk_tool() {
    local tool="$1"
    shift
    case "$tool" in
        report|usage)
            "$SCRIPT_DIR/bin/disk/disk_usage_report.sh" "$@"
            ;;
        find-large|findlarge)
            "$SCRIPT_DIR/bin/disk/find_large_files.sh" "$@"
            ;;
        alert)
            "$SCRIPT_DIR/bin/disk/disk_alert.sh" "$@"
            ;;
        fsck|check)
            "$SCRIPT_DIR/bin/disk/fsck_wrapper.sh" "$@"
            ;;
        *)
            print_error "Unknown disk tool: $tool"
            echo "Available: report, find-large, alert, fsck"
            ;;
    esac
}

run_user_tool() {
    local tool="$1"
    shift
    case "$tool" in
        create|batch-create)
            "$SCRIPT_DIR/bin/user/batch_create_users.sh" "$@"
            ;;
        delete|batch-delete)
            "$SCRIPT_DIR/bin/user/batch_delete_users.sh" "$@"
            ;;
        audit|permissions)
            "$SCRIPT_DIR/bin/user/audit_permissions.sh" "$@"
            ;;
        login|history)
            "$SCRIPT_DIR/bin/user/login_history.sh" "$@"
            ;;
        password|policy)
            "$SCRIPT_DIR/bin/user/check_password_policy.sh" "$@"
            ;;
        *)
            print_error "Unknown user tool: $tool"
            echo "Available: create, delete, audit, login, password"
            ;;
    esac
}

run_network_tool() {
    local tool="$1"
    shift
    case "$tool" in
        monitor|netstat)
            "$SCRIPT_DIR/bin/network/netstat_monitor.sh" "$@"
            ;;
        scan|port)
            "$SCRIPT_DIR/bin/network/port_scan.sh" "$@"
            ;;
        speed|speedtest)
            "$SCRIPT_DIR/bin/network/speedtest.sh" "$@"
            ;;
        firewall|fw)
            "$SCRIPT_DIR/bin/network/firewall_manager.sh" "$@"
            ;;
        *)
            print_error "Unknown network tool: $tool"
            echo "Available: monitor, scan, speed, firewall"
            ;;
    esac
}

run_backup_tool() {
    local tool="$1"
    shift
    case "$tool" in
        incremental|inc)
            "$SCRIPT_DIR/bin/backup/incremental_backup.sh" "$@"
            ;;
        mysql)
            "$SCRIPT_DIR/bin/backup/mysql_backup.sh" "$@"
            ;;
        postgres|pg)
            "$SCRIPT_DIR/bin/backup/pg_backup.sh" "$@"
            ;;
        policy)
            "$SCRIPT_DIR/bin/backup/backup_policy.sh" "$@"
            ;;
        restore|test)
            "$SCRIPT_DIR/bin/backup/restore_test.sh" "$@"
            ;;
        *)
            print_error "Unknown backup tool: $tool"
            echo "Available: incremental, mysql, postgres, policy, restore"
            ;;
    esac
}

# Main execution
if [ $# -eq 0 ]; then
    show_help
    exit 1
fi

CATEGORY="$1"
shift

case "$CATEGORY" in
    help|--help|-h)
        show_help
        ;;
    version|--version|-v)
        show_version
        ;;
    config|--config)
        show_config
        ;;
    disk)
        if [ $# -eq 0 ]; then
            print_error "No disk tool specified"
            echo "Available: report, find-large, alert, fsck"
            exit 1
        fi
        run_disk_tool "$@"
        ;;
    user)
        if [ $# -eq 0 ]; then
            print_error "No user tool specified"
            echo "Available: create, delete, audit, login, password"
            exit 1
        fi
        run_user_tool "$@"
        ;;
    network)
        if [ $# -eq 0 ]; then
            print_error "No network tool specified"
            echo "Available: monitor, scan, speed, firewall"
            exit 1
        fi
        run_network_tool "$@"
        ;;
    backup)
        if [ $# -eq 0 ]; then
            print_error "No backup tool specified"
            echo "Available: incremental, mysql, postgres, policy, restore"
            exit 1
        fi
        run_backup_tool "$@"
        ;;
    *)
        print_error "Unknown category: $CATEGORY"
        echo ""
        show_help
        exit 1
        ;;
esac