#!/bin/bash
source lab-env.sh

REPORT_FILE="storage-performance-report-$(date +%Y%m%d-%H%M%S).txt"

cat > "$REPORT_FILE" << 'REPORT_EOF'
# OpenShift Data Foundation Performance Tuning Report

## Executive Summary
This report documents the storage performance monitoring and tuning activities
performed on the OpenShift Data Foundation cluster in Lab 19.

## Optimizations Applied

### 1. Ceph Configuration Tuning
- Adjusted OSD operation queue settings (wpq, high cutoff)
- Reduced backfill/recovery concurrency to limit contention during rebalance
- Set explicit OSD memory targets and op-thread sharding
- Enabled and sized RBD client-side caching

### 2. Storage Class Optimization
- Created a high-IOPS storage class with noatime/nodiratime mount options
- Used ext4 with discard support for faster block reclamation

REPORT_EOF

echo "## Baseline fio Results" >> "$REPORT_FILE"
echo '' >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "## Optimized fio Results" >> "$REPORT_FILE"
echo '' >> "$REPORT_FILE"

echo "" >> "$REPORT_FILE"
echo "## Detailed Comparison" >> "$REPORT_FILE"
echo '' >> "$REPORT_FILE"

cat >> "$REPORT_FILE" << 'REPORT_EOF'

## Final Cluster Health Check
REPORT_EOF

echo '' >> "$REPORT_FILE"

cat >> "$REPORT_FILE" << 'REPORT_EOF'

## Recommendations
- Re-run this test suite after any Ceph version upgrade to confirm tuning still applies.
- Track IOPS and latency trends over time in Grafana rather than relying on single snapshots.
- Validate tuning changes against real application workloads, not only synthetic fio tests.
REPORT_EOF

echo "Report saved to "
