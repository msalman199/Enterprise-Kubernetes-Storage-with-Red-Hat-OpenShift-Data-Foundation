#!/bin/bash

# PVC Provisioning Script
# Usage: ./provision-pvc.sh <name> <namespace> <size> <app-label> [storage-class]

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

DEFAULT_STORAGE_CLASS="ocs-storagecluster-ceph-rbd"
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
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $message" >> "${LOG_DIR}/pvc-provisioning.log"
}

validate_inputs() {
    if [[ -z "$PVC_NAME" || -z "$NAMESPACE" || -z "$SIZE" || -z "$APP_LABEL" ]]; then
        print_status $RED "Error: Missing required parameters"
        echo "Usage: $0 <name> <namespace> <size> <app-label> [storage-class]"
        echo "Example: $0 my-app-data default 10Gi web-app"
        exit 1
    fi

    if [[ ! "$SIZE" =~ ^[0-9]+[GMK]i?$ ]]; then
        print_status $RED "Error: Invalid size format. Use format like 10Gi, 500Mi, etc."
        exit 1
    fi
}

check_namespace() {
    if ! oc get namespace "$NAMESPACE" &>/dev/null; then
        print_status $YELLOW "Namespace '$NAMESPACE' does not exist. Creating..."
        oc create namespace "$NAMESPACE"
        log_message "Created namespace: $NAMESPACE"
    fi
}

check_pvc_exists() {
    if oc get pvc "$PVC_NAME" -n "$NAMESPACE" &>/dev/null; then
        print_status $RED "Error: PVC '$PVC_NAME' already exists in namespace '$NAMESPACE'"
        exit 1
    fi
}

create_pvc() {
    local temp_file=$(mktemp)

    sed -e "s/PLACEHOLDER_NAME/$PVC_NAME/g" \
        -e "s/PLACEHOLDER_NAMESPACE/$NAMESPACE/g" \
        -e "s/PLACEHOLDER_SIZE/$SIZE/g" \
        -e "s/PLACEHOLDER_APP/$APP_LABEL/g" \
        -e "s/PLACEHOLDER_STORAGECLASS/$STORAGE_CLASS/g" \
        "$TEMPLATE_DIR/pvc-template.yaml" > "$temp_file"

    if oc apply -f "$temp_file"; then
        print_status $GREEN "Successfully created PVC: $PVC_NAME"
        log_message "Created PVC: $PVC_NAME in namespace: $NAMESPACE with size: $SIZE"
    else
        print_status $RED "Failed to create PVC: $PVC_NAME"
        log_message "Failed to create PVC: $PVC_NAME"
        rm -f "$temp_file"
        exit 1
    fi

    rm -f "$temp_file"
}

wait_for_binding() {
    print_status $YELLOW "Waiting for PVC to be bound..."
    local timeout=300
    local elapsed=0

    while [[ $elapsed -lt $timeout ]]; do
        local status=$(oc get pvc "$PVC_NAME" -n "$NAMESPACE" -o jsonpath='{.status.phase}' 2>/dev/null || echo "")

        if [[ "$status" == "Bound" ]]; then
            print_status $GREEN "PVC successfully bound!"
            log_message "PVC $PVC_NAME bound successfully"
            return 0
        elif [[ "$status" == "Pending" ]]; then
            print_status $YELLOW "PVC still pending... (${elapsed}s elapsed)"
        else
            print_status $RED "PVC in unexpected state: $status"
        fi

        sleep 10
        elapsed=$((elapsed + 10))
    done

    print_status $RED "Timeout waiting for PVC to be bound"
    log_message "Timeout waiting for PVC $PVC_NAME to be bound"
    return 1
}

main() {
    PVC_NAME=$1
    NAMESPACE=$2
    SIZE=$3
    APP_LABEL=$4
    STORAGE_CLASS=${5:-$DEFAULT_STORAGE_CLASS}

    mkdir -p "$LOG_DIR"

    print_status $YELLOW "Starting PVC provisioning process..."
    log_message "Starting PVC provisioning: $PVC_NAME"

    validate_inputs
    check_namespace
    check_pvc_exists
    create_pvc
    wait_for_binding

    print_status $GREEN "PVC provisioning completed successfully!"

    echo ""
    print_status $GREEN "PVC Details:"
    oc get pvc "$PVC_NAME" -n "$NAMESPACE" -o wide
}

main "$@"
