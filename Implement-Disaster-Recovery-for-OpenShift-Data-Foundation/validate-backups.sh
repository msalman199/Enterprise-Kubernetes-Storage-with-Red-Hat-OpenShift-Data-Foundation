#!/bin/bash

echo "=== Backup Validation Report ==="
echo "Date: $(date)"
echo

# Check OADP operator status
echo "1. OADP Operator Status:"
oc get pods -n openshift-adp | grep -E "(velero|restic)"
echo

# Check backup storage location
echo "2. Backup Storage Location:"
oc get backupstoragelocation -n openshift-adp -o wide
echo

# List all backups
echo "3. Available Backups:"
oc get backup -n openshift-adp -o custom-columns=NAME:.metadata.name,STATUS:.status.phase,CREATED:.metadata.creationTimestamp
echo

# List all restores
echo "4. Restore Operations:"
oc get restore -n openshift-adp -o custom-columns=NAME:.metadata.name,STATUS:.status.phase,CREATED:.metadata.creationTimestamp
echo

# Check scheduled backups
echo "5. Backup Schedules:"
oc get schedule -n openshift-adp -o wide
echo

echo "=== Validation Complete ==="
