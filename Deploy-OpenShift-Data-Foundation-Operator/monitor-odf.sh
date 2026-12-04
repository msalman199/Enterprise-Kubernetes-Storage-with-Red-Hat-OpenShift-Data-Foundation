#!/bin/bash
echo "=== ODF Operator Status ==="
oc get csv -n openshift-storage
echo ""
echo "=== ODF Pods Status ==="
oc get pods -n openshift-storage
echo ""
echo "=== Available CRDs ==="
oc get crd | grep -E "(odf|ocs|rook|ceph)" | wc -l
echo "Total ODF-related CRDs installed"
