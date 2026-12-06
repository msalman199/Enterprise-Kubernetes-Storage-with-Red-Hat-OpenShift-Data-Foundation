#!/bin/bash

# Storage Monitoring and Alerting Script
# Usage: ./monitor-storage.sh [namespace]

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOG_DIR="${SCRIPT_DIR}/../logs"
NAMESPACE_FILTER="${1:-}"
ALERT_THRESHOLD_PERCENT=80

print_status() {
    local color=$1
    local message=$2
    echo -e "${color}[$(date '+%Y-%m-%d %H:%M:%S')] ${message}${NC}"
}

log_alert() {
    local message=$1
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] ALERT: $message" >> "${LOG_DIR}/storage-alerts.log"
}

# Check PVCs stuck in Pending for longer than acceptable
check_pending_pvcs() {
    print_status $YELLOW "Checking for PVCs stuck in Pending state..."
    local ns_arg="--all-namespaces"
    [[ -n "$NAMESPACE_FILTER" ]] && ns_arg="-n $NAMESPACE_FILTER"

    local pending_pvcs
    pending_pvcs=$(oc get pvc $ns_arg --field-selector=status.phase=Pending \
        -o jsonpath='{range .items[*]}{.metadata.namespace}{"/"}{.metadata.name}{"\n"}{end}' 2>/dev/null || true)

    if [[ -n "$pending_pvcs" ]]; then
        print_status $RED "Found PVCs in Pending state:"
        echo "$pending_pvcs"
        log_alert "PVCs stuck in Pending: $(echo "$pending_pvcs" | tr '\n' ' ')"
    else
        print_status $GREEN "No PVCs stuck in Pending."
    fi
}

# Check for failed or not-ready VolumeSnapshots
check_snapshot_health() {
    print_status $YELLOW "Checking VolumeSnapshot health..."
    local ns_arg="--all-namespaces"
    [[ -n "$NAMESPACE_FILTER" ]] && ns_arg="-n $NAMESPACE_FILTER"

    local not_ready
    not_ready=$(oc get volumesnapshot $ns_arg -l created-by=automation-script \
        -o jsonpath='{range .items[?(@.status.readyToUse!=true)]}{.metadata.namespace}{"/"}{.metadata.name}{"\n"}{end}' 2>/dev/null || true)

    if [[ -n "$not_ready" ]]; then
        print_status $RED "Found VolumeSnapshots not ready:"
        echo "$not_ready"
        log_alert "Snapshots not ready: $(echo "$not_ready" | tr '\n' ' ')"
    else
        print_status $GREEN "All automation-created snapshots are ready."
    fi
}

# Check the most recent backup-operations.log entries for failures
check_recent_backup_failures() {
    print_status $YELLOW "Checking recent backup log for failures..."
    local log_file="${LOG_DIR}/backup-operations.log"

    if [[ -f "$log_file" ]]; then
        local failures
        failures=$(tail -n 100 "$log_file" | grep -c "Backup failed" || true)
        if [[ "$failures" -gt 0 ]]; then
            print_status $RED "Found $failures recent backup failure(s) in log"
            log_alert "$failures recent backup failure(s) detected in backup-operations.log"
        else
            print_status $GREEN "No recent backup failures found."
        fi
    else
        print_status $YELLOW "No backup log found yet at $log_file"
    fi
}

# Check PVC capacity usage where metrics are available via oc describe
check_pvc_capacity() {
    print_status $YELLOW "Checking PVC capacity requests vs storage class limits (informational)..."
    local ns_arg="--all-namespaces"
    [[ -n "$NAMESPACE_FILTER" ]] && ns_arg="-n $NAMESPACE_FILTER"

    oc get pvc $ns_arg -l created-by=automation-script \
        -o custom-columns="NAMESPACE:.metadata.namespace,NAME:.metadata.name,CAPACITY:.status.capacity.storage,STATUS:.status.phase" 2>/dev/null || true
}

main() {
    mkdir -p "$LOG_DIR"
    print_status $YELLOW "Starting storage monitoring sweep..."

    check_pending_pvcs
    check_snapshot_health
    check_recent_backup_failures
    check_pvc_capacity

    print_status $GREEN "Monitoring sweep completed. See ${LOG_DIR}/storage-alerts.log for any alerts."
}

main "$@"
