#!/bin/bash

# Comprehensive Storage Backup Script
# Usage: ./backup-storage.sh [config-file]

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="${SCRIPT_DIR}/../logs"
BACKUP_DIR="${SCRIPT_DIR}/../backups"
CONFIG_FILE="${1:-${SCRIPT_DIR}/../templates/backup-config.yaml}"

print_status() {
    local color=$1
    local message=$2
    echo -e "${color}[$(date '+%Y-%m-%d %H:%M:%S')] ${message}${NC}"
}

log_message() {
    local message=$1
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" >> "${LOG_DIR}/backup-operations.log"
}

send_notification() {
    local status=$1
    local message=$2
    log_message "NOTIFICATION [$status]: $message"
    # Integration point: forward to Slack/email/Alertmanager webhook here, e.g.:
    # curl -s -X POST -H 'Content-type: application/json' \
    #   --data "{\"text\":\"[$status] $message\"}" "$SLACK_WEBHOOK_URL"
}

create_default_config() {
    if [[ ! -f "$CONFIG_FILE" ]]; then
        print_status $YELLOW "Configuration file not found. Creating default configuration..."
        mkdir -p "$(dirname "$CONFIG_FILE")"
        cat > "$CONFIG_FILE" << 'EOFCONFIG'
retention_days: 7
notification_enabled: true

pvcs_to_backup:
  - test-pvc,default,daily
EOFCONFIG
        print_status $GREEN "Default configuration created at: $CONFIG_FILE"
    fi
}

parse_backup_config() {
    if [[ ! -f "$CONFIG_FILE" ]]; then
        print_status $RED "Error: Configuration file not found: $CONFIG_FILE"
        exit 1
    fi

    RETENTION_DAYS=$(grep "^retention_days:" "$CONFIG_FILE" | awk '{print $2}')
    RETENTION_DAYS=${RETENTION_DAYS:-7}

    NOTIFICATION_ENABLED=$(grep "^notification_enabled:" "$CONFIG_FILE" | awk '{print $2}')
    NOTIFICATION_ENABLED=${NOTIFICATION_ENABLED:-true}
}

# Parses the "pvcs_to_backup" list. Each entry is a line like:
#   - test-pvc,default,daily
# This function extracts name, namespace, and backup_type and stores
# them as newline-separated "name,namespace,backup_type" records in PVC_LIST.
get_pvcs_to_backup() {
    PVC_LIST=$(sed -n '/^pvcs_to_backup:/,$p' "$CONFIG_FILE" | \
        grep -E '^\s*-\s*[A-Za-z0-9_.-]+,[A-Za-z0-9_.-]+,[A-Za-z0-9_.-]+' | \
        sed -e 's/^\s*-\s*//' -e 's/\s*$//')

    if [[ -z "$PVC_LIST" ]]; then
        print_status $RED "Error: No PVC entries found in configuration file"
        exit 1
    fi
}

# Backs up a single PVC by creating a snapshot via create-snapshot.sh
backup_single_pvc() {
    local name=$1
    local namespace=$2
    local backup_type=$3

    print_status $BLUE "Backing up PVC: $name (namespace: $namespace, type: $backup_type)"

    if "${SCRIPT_DIR}/create-snapshot.sh" "$name" "$namespace" "$backup_type"; then
        print_status $GREEN "Backup succeeded for: $name"
        log_message "Backup succeeded for PVC: $name in namespace: $namespace"
        return 0
    else
        print_status $RED "Backup failed for: $name"
        log_message "Backup failed for PVC: $name in namespace: $namespace"
        send_notification "FAILURE" "Backup failed for PVC $name in namespace $namespace"
        return 1
    fi
}

# Runs the cleanup script for each unique namespace/backup_type combination
run_retention_cleanup() {
    print_status $YELLOW "Applying retention policy (${RETENTION_DAYS} days)..."

    local seen_combos=""
    while IFS=',' read -r name namespace backup_type; do
        local combo="${namespace}:${backup_type}"
        if [[ "$seen_combos" != *"$combo"* ]]; then
            seen_combos="${seen_combos} ${combo}"
            "${SCRIPT_DIR}/cleanup-snapshots.sh" "$RETENTION_DAYS" "$namespace" "$backup_type" || true
        fi
    done <<< "$PVC_LIST"
}

main() {
    mkdir -p "$LOG_DIR" "$BACKUP_DIR"

    print_status $YELLOW "Starting scheduled backup process..."
    log_message "Starting backup run using config: $CONFIG_FILE"

    create_default_config
    parse_backup_config
    get_pvcs_to_backup

    local success_count=0
    local failure_count=0

    while IFS=',' read -r name namespace backup_type; do
        if [[ -n "$name" ]]; then
            if backup_single_pvc "$name" "$namespace" "$backup_type"; then
                ((success_count++))
            else
                ((failure_count++))
            fi
        fi
    done <<< "$PVC_LIST"

    run_retention_cleanup

    print_status $GREEN "Backup run completed!"
    print_status $GREEN "Successful: $success_count"
    print_status $RED "Failed: $failure_count"

    log_message "Backup run completed. Success: $success_count, Failed: $failure_count"

    if [[ "$NOTIFICATION_ENABLED" == "true" ]]; then
        send_notification "SUMMARY" "Backup run finished: $success_count succeeded, $failure_count failed"
    fi

    if [[ $failure_count -gt 0 ]]; then
        exit 1
    fi
}

main "$@"
