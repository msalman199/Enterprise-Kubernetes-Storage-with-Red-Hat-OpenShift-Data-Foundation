#!/bin/bash

NAMESPACE="storage-scaling-test"
PVC_NAME="test-storage-pvc"

echo "=== Storage Scaling Validation Tests ==="

# Test 1: Verify PVC expansion capability
echo "Test 1: Checking PVC expansion capability..."
EXPANSION_ENABLED=$(oc get storageclass dynamic-ceph-rbd -o jsonpath='{.allowVolumeExpansion}')
if [ "$EXPANSION_ENABLED" = "true" ]; then
    echo "✓ PASS: Storage class supports volume expansion"
else
    echo "✗ FAIL: Storage class does not support volume expansion"
fi

# Test 2: Verify current PVC size
echo
echo "Test 2: Checking current PVC size..."
CURRENT_SIZE=$(oc get pvc $PVC_NAME -n $NAMESPACE -o jsonpath='{.status.capacity.storage}')
REQUESTED_SIZE=$(oc get pvc $PVC_NAME -n $NAMESPACE -o jsonpath='{.spec.resources.requests.storage}')
echo "Current capacity: $CURRENT_SIZE"
echo "Requested size: $REQUESTED_SIZE"

if [ "$CURRENT_SIZE" = "$REQUESTED_SIZE" ]; then
    echo "✓ PASS: PVC size matches requested size"
else
    echo "⚠ WARNING: PVC size mismatch - expansion may be in progress"
fi

# Test 3: Verify pod can access expanded storage
echo
echo "Test 3: Checking pod storage access..."
POD_NAME=$(oc get pods -n $NAMESPACE -l app=storage-test -o jsonpath='{.items[0].metadata.name}')
if [ ! -z "$POD_NAME" ] && [ "$POD_NAME" != "null" ]; then
    MOUNT_SIZE=$(oc exec -n $NAMESPACE $POD_NAME -- df /data 2>/dev/null | tail -1 | awk '{print $2}')
    if [ ! -z "$MOUNT_SIZE" ]; then
        echo "✓ PASS: Pod can access storage mount"
        echo "  Mount size: $MOUNT_SIZE KB"
    else
        echo "✗ FAIL: Unable to access storage mount in pod"
    fi
else
    echo "✗ FAIL: No active pods found"
fi

# Test 4: Verify storage backend health
echo
echo "Test 4: Checking storage backend health..."
CEPH_HEALTH=$(oc get cephcluster -n openshift-storage -o jsonpath='{.items[0].status.ceph.health}' 2>/dev/null)
if [ "$CEPH_HEALTH" = "HEALTH_OK" ]; then
    echo "✓ PASS: Ceph cluster is healthy"
else
    echo "⚠ WARNING: Ceph cluster health: $CEPH_HEALTH"
fi

echo
echo "=== Validation Complete ==="
