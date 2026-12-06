#!/bin/bash

NAMESPACE="storage-scaling-test"

echo "=== OpenShift Data Foundation Storage Metrics ==="
echo "Date: $(date)"
echo

# Storage Cluster Status
echo "1. Storage Cluster Status:"
oc get storagecluster -n openshift-storage -o custom-columns=NAME:.metadata.name,PHASE:.status.phase,VERSION:.status.version

echo
echo "2. Ceph Cluster Health:"
oc get cephcluster -n openshift-storage -o custom-columns=NAME:.metadata.name,HEALTH:.status.ceph.health,STATE:.status.state

echo
echo "3. Storage Classes:"
oc get storageclass | grep -E "(NAME|ceph|ocs)"

echo
echo "4. Persistent Volumes:"
oc get pv | grep -E "(NAME|test-storage|ceph)"

echo
echo "5. PVC Status in Test Namespace:"
oc get pvc -n $NAMESPACE -o custom-columns=NAME:.metadata.name,STATUS:.status.phase,CAPACITY:.status.capacity.storage,STORAGECLASS:.spec.storageClassName

echo
echo "6. Pod Storage Usage:"
for pod in $(oc get pods -n $NAMESPACE -l app=storage-test -o jsonpath='{.items[*].metadata.name}'); do
    echo "Pod: $pod"
    oc exec -n $NAMESPACE $pod -- df -h /data 2>/dev/null || echo "  Unable to get storage info"
done

echo
echo "7. Storage Pool Usage:"
oc get cephblockpool -n openshift-storage -o custom-columns=NAME:.metadata.name,REPLICAS:.spec.replicated.size,COMPRESSION:.spec.compressionMode

echo "=== End of Storage Metrics ==="
