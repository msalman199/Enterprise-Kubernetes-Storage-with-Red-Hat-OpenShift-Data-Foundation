#!/bin/bash
source lab-env.sh

echo "=== Performance Comparison Report ==="
echo

echo "--- Baseline fio output ---"
if [ -f "baseline-iops-test.log" ]; then
  cat baseline-iops-test.log
fi

echo
echo "--- Baseline snapshot (ceph status excerpt) ---"
grep -A4 "read_bytes_sec" baseline-snapshot.txt

echo
echo "--- Optimized snapshot (ceph status excerpt) ---"
grep -A4 "read_bytes_sec" optimized-snapshot.txt

echo
echo "=== Live Ceph Cluster Status ==="
oc exec -n openshift-storage "$CEPH_MGR_POD" -- ceph status
