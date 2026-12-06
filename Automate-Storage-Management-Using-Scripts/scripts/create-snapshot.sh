#!/bin/bash

# Volume Snapshot Creation Script
# Usage: ./create-snapshot.sh <pvc-name> <namespace> [backup-type] [snapshot-class]

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

DEFAULT_SNAPSHOT_CLASS="ocs-storagecluster-rbdplugin-snapclass"
DEFAULT_BACKUP_TYPE="manual"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TEMPLATE_DIR="${SCRIPT_DIR}/../templates"
LOG_DIR="${SCRIPT_DIR}/../logs"

print_status() {
    local color=$1
    local message=$2
    echo -e "${color}[$(date '+%Y-%m-%d %H:%M:%S')] ${message}${NC}"
}

log_message() {
    local message=$1
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" >> "${LOG_DIR}/snapshot-operations.log"
}

validate_inputs() {
    if [[ -z "$PVC_NAME" || -z "$NAMESPACE" ]]; then
        print_status $RED "Error: Missing required parameters"
        echo "Usage: $0 <pvc-name> <namespace> [backup-type] [snapshot-class]"
        exit 1
    fi
}

check_pvc_exists() {
    if ! oc get pvc "$PVC_NAME" -n "$NAMESPACE" &>/dev/null; then
        print_status $RED "Error: PVC '$PVC_NAME' does not exist in namespace '$NAMESPACE'"
        exit 1
    fi

    local pvc_status=$(oc get pvc "$PVC_NAME" -n "$NAMESPACE" -o jsonpath='{.status.phase}')
    if [[ "$pvc_status" != "Bound" ]]; then
        print_status $RED "Error: PVC '$PVC_NAME' is not bound (status: $pvc_status)"
        exit 1
    fi
}

generate_snapshot_name() {
    local timestamp=$(date +%Y%m%d-%H%M%S)
    SNAPSHOT_NAME="${PVC_NAME}-${BACKUP_TYPE}-${timestamp}"
}

get_app_label() {
    APP_LABEL=$(oc get pvc "$PVC_NAME" -n "$NAMESPACE" -o jsonpath='{.metadata.labels.app}' 2>/dev/null || echo "unknown")
}

create_snapshot() {
    local temp_file=$(mktemp)

    sed -e "s/PLACEHOLDER_SNAPSHOT_NAME/$SNAPSHOT_NAME/g" \
        -e "s/PLACEHOLDER_NAMESPACE/$NAMESPACE/g" \
        -e "s/PLACEHOLDER_PVC_NAME/$PVC_NAME/g" \
        -e "s/PLACEHOLDER_APP/$APP_LABEL/g" \
        -e "s/PLACEHOLDER_BACKUP_TYPE/$BACKUP_TYPE/g" \
        -e "s/PLACEHOLDER_SNAPSHOT_CLASS/$SNAPSHOT_CLASS/g" \
        "$TEMPLATE_DIR/snapshot-template.yaml" > "$temp_file"

    if oc apply -f "$temp_file"; then
        print_status $GREEN "Successfully created snapshot: $SNAPSHOT_NAME"
        log_message "Created snapshot: $SNAPSHOT_NAME for PVC: $PVC_NAME"
    else
        print_status $RED "Failed to create snapshot: $SNAPSHOT_NAME"
        log_message "Failed to create snapshot: $SNAPSHOT_NAME"
        rm -f "$temp_file"
        exit 1
    fi

    rm -f "$temp_file"
}

wait_for_snapshot_ready() {
    print_status $YELLOW "Waiting for snapshot to be ready..."
    local timeout=300
    local elapsed=0

    while [[ $elapsed -lt $timeout ]]; do
        local ready_status=$(oc get volumesnapshot "$SNAPSHOT_NAME" -n "$NAMESPACE" -o jsonpath='{.status.readyToUse}' 2>/dev/null || echo "false")

        if [[ "$ready_status" == "true" ]]; then
            print_status $GREEN "Snapshot is ready to use!"
            log_message "Snapshot $SNAPSHOT_NAME is ready"
            return 0
        else
            print_status $YELLOW "Snapshot not ready yet... (${elapsed}s elapsed)"
        fi

        sleep 10
        elapsed=$((elapsed + 10))
    done

    print_status $RED "Timeout waiting for snapshot to be ready"
    log_message "Timeout waiting for snapshot $SNAPSHOT_NAME to be ready"
    return 1
}

main() {
    PVC_NAME=$1
    NAMESPACE=$2
    BACKUP_TYPE=${3:-$DEFAULT_BACKUP_TYPE}
    SNAPSHOT_CLASS=${4:-$DEFAULT_SNAPSHOT_CLASS}

    mkdir -p "$LOG_DIR"

    print_status $YELLOW "Starting snapshot creation process..."
    log_message "Starting snapshot creation for PVC: $PVC_NAME"

    validate_inputs
    check_pvc_exists
    generate_snapshot_name
    get_app_label
    create_snapshot
    wait_for_snapshot_ready

    print_status $GREEN "Snapshot creation completed successfully!"

    echo ""
    print_status $GREEN "Snapshot Details:"
    oc get volumesnapshot "$SNAPSHOT_NAME" -n "$NAMESPACE" -o wide

    echo "$SNAPSHOT_NAME:$NAMESPACE:$(date):$BACKUP_TYPE" >> "${LOG_DIR}/created-snapshots.log"
}

main "$@"
