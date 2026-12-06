#!/bin/bash

NAMESPACE="storage-scaling-test"
PVC_NAME="test-storage-pvc"
SCALE_THRESHOLD=80
SCALE_FACTOR=1.5

echo "Starting automated storage scaling monitor..."

while true; do
    # Get current pod
    POD_NAME=$(oc get pods -n $NAMESPACE -l app=storage-test -o jsonpath='{.items[0].metadata.name}')
    
    if [ ! -z "$POD_NAME" ] && [ "$POD_NAME" != "null" ]; then
        # Check storage usage
        USAGE=$(oc exec -n $NAMESPACE $POD_NAME -- df /data 2>/dev/null | tail -1 | awk '{print $5}' | sed 's/%//' 2>/dev/null)
        
        if [[ "$USAGE" =~ ^[0-9]+$ ]] && [ "$USAGE" -gt "$SCALE_THRESHOLD" ]; then
            echo "$(date): High storage usage detected: ${USAGE}%"
            
            # Get current storage size
            CURRENT_SIZE=$(oc get pvc $PVC_NAME -n $NAMESPACE -o jsonpath='{.spec.resources.requests.storage}' | sed 's/Gi//')
            NEW_SIZE=$(echo "$CURRENT_SIZE * $SCALE_FACTOR" | bc | cut -d. -f1)
            
            echo "Scaling storage from ${CURRENT_SIZE}Gi to ${NEW_SIZE}Gi"
            
            # Perform scaling
            oc patch pvc $PVC_NAME -n $NAMESPACE -p "{\"spec\":{\"resources\":{\"requests\":{\"storage\":\"${NEW_SIZE}Gi\"}}}}"
            
            echo "Storage scaling initiated. Waiting for completion..."
            sleep 300  # Wait 5 minutes before next check
        else
            echo "$(date): Storage usage: ${USAGE}% (within threshold)"
        fi
    else
        echo "$(date): No active pods found"
    fi
    
    sleep 120  # Check every 2 minutes
done
