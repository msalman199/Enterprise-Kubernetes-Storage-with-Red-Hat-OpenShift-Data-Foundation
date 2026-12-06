#!/bin/bash
source lab-env.sh

OUTFILE="$1"
if [ -z "$OUTFILE" ]; then
  echo "Usage: $0 <output-file>"
  exit 1
fi

{
  echo "=== Snapshot taken at $(date) ==="
  echo
  echo "--- ceph osd perf ---"
  oc exec -n openshift-storage "$CEPH_MGR_POD" -- ceph osd perf
  echo
  echo "--- ceph status ---"
  oc exec -n openshift-storage "$CEPH_MGR_POD" -- ceph status
  echo
  echo "--- ceph -s json (read/write bytes per sec) ---"
  oc exec -n openshift-storage "$CEPH_MGR_POD" -- ceph status -f json | \
    jq '{read_bytes_sec: .pgmap.read_bytes_sec, write_bytes_sec: .pgmap.write_bytes_sec, read_op_per_sec: .pgmap.read_op_per_sec, write_op_per_sec: .pgmap.write_op_per_sec}'
} > "$OUTFILE"

echo "Snapshot written to $OUTFILE"
