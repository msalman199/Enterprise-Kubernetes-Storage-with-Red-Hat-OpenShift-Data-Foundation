#!/bin/bash

# Snapshot Cleanup Script
# Usage: ./cleanup-snapshots.sh <retention-days> [namespace] [backup-type]

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="${SCRIPT_DIR}/../logs"

print_status() {
    local color=$1
    local message=$2
    echo -e "${color}[$(date '+%Y-%m-%d %H:%M:%S')] ${message}${NC}"
}

log_message() {
    local message=$1
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" >> "${LOG_DIR}/snapshot-cleanup.log"
}

validate_inputs() {
    if [[ -z "$RETENTION_DAYS" ]]; then
        print_status $RED "Error: Retention days parameter required"
        echo "Usage: $0 <retention-days> [namespace] [backup-type]"
        exit 1
    fi

    if ! [[ "$RETENTION_DAYS" =~ ^[0-9]+$ ]]; then
        print_status $RED "Error: Retention days must be a positive integer"
        exit 1
    fi
}

calculate_cutoff_date() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        CUTOFF_DATE=$(date -v-${RETENTION_DAYS}d +%Y-%m-%d)
    else
        CUTOFF_DATE=$(date -d "${RETENTION_DAYS} days ago" +%Y-%m-%d)
    fi
}

get_snapshots_to_delete() {
    local namespace_filter=""
    local label_filter=""

    if [[ -n "$NAMESPACE" ]]; then
        namespace_filter="-n $NAMESPACE"
    else
        namespace_filter="--all-namespaces"
    fi

    if [[ -n "$BACKUP_TYPE" ]]; then
        label_filter="-l backup-type=$BACKUP_TYPE"
    fi

    oc get volumesnapshot $namespace_filter $label_filter -l created-by=automation-script \
        -o jsonpath='{range .items[*]}{.metadata.name}{"\t"}{.metadata.namespace}{"\t"}{.metadata.creationTimestamp}{"\n"}{end}' 2>/dev/null || true
}

should_delete_snapshot() {
    local creation_date=$1
    local snapshot_date=$(echo "$creation_date" | cut -d'T' -f1)

    if [[ "$snapshot_date" < "$CUTOFF_DATE" ]]; then
        return 0
    else
        return 1
    fi
}

delete_snapshot() {
    local snapshot_name=$1
    local namespace=$2

    if oc delete volumesnapshot "$snapshot_name" -n "$namespace" &>/dev/null; then
        print_status $GREEN "Deleted snapshot: $snapshot_name (namespace: $namespace)"
        log_message "Deleted snapshot: $snapshot_name in namespace: $namespace"
        return 0
    else
        print_status $RED "Failed to delete snapshot: $snapshot_name (namespace: $namespace)"
        log_message "Failed to delete snapshot: $snapshot_name in namespace: $namespace"
        return 1
    fi
}

main() {
    RETENTION_DAYS=$1
    NAMESPACE=$2
    BACKUP_TYPE=$3

    mkdir -p "$LOG_DIR"

    print_status $YELLOW "Starting snapshot cleanup process..."
    log_message "Starting snapshot cleanup with retention: $RETENTION_DAYS days"

    validate_inputs
    calculate_cutoff_date

    print_status $BLUE "Cutoff date: $CUTOFF_DATE (snapshots older than this will be deleted)"

    local deleted_count=0
    local kept_count=0
    local failed_count=0

    while IFS=$'\t' read -r snapshot_name snapshot_namespace creation_timestamp; do
        if [[ -n "$snapshot_name" ]]; then
            if should_delete_snapshot "$creation_timestamp"; then
                print_status $YELLOW "Deleting old snapshot: $snapshot_name (created: $creation_timestamp)"
                if delete_snapshot "$snapshot_name" "$snapshot_namespace"; then
                    ((deleted_count++))
                else
                    ((failed_count++))
                fi
            else
                print_status $BLUE "Keeping recent snapshot: $snapshot_name (created: $creation_timestamp)"
                ((kept_count++))
            fi
        fi
    done < <(get_snapshots_to_delete)

    print_status $GREEN "Snapshot cleanup completed!"
    print_status $GREEN "Deleted: $deleted_count"
    print_status $BLUE "Kept: $kept_count"
    if [[ $failed_count -gt 0 ]]; then
        print_status $RED "Failed: $failed_count"
    fi

    log_message "Cleanup completed. Deleted: $deleted_count, Kept: $kept_count, Failed: $failed_count"
}

main "$@"
