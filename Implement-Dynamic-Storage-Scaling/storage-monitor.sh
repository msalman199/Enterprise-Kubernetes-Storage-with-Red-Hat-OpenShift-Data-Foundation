#!/bin/bash

NAMESPACE="storage-scaling-test"
PVC_NAME="test-storage-pvc"
THRESHOLD=75

echo "Starting storage monitoring for PVC: $PVC_NAME"

while true; do
    # Get PVC usage information
    POD_NAME=$(oc get pods -n $NAMESPACE -l app=storage-test -o jsonpath='{.items[0].metadata.name}')
    
    if [ ! -z "$POD_NAME" ]; then
        # Check storage usage inside the pod
        USAGE=$(oc exec -n $NAMESPACE $POD_NAME -- df /data | tail -1 | awk '{print $5}' | sed 's/%//')
        
        echo "$(date): Storage usage: ${USAGE}%"
        
        if [ "$USAGE" -gt "$THRESHOLD" ]; then
            echo "WARNING: Storage usage ($USAGE%) exceeds threshold ($THRESHOLD%)"
            echo "Triggering storage expansion..."
            
            # Get current storage size
            CURRENT_SIZE=$(oc get pvc $PVC_NAME -n $NAMESPACE -o jsonpath='{.spec.resources.requests.storage}')
            echo "Current storage size: $CURRENT_SIZE"
        fi
    else
        echo "$(date): Pod not found or not ready"
    fi
    
    sleep 60
done
