#!/bin/bash

echo "=== Storage Security Audit ==="
echo

echo "1. Checking RBAC Configuration:"
oc get clusterroles | grep storage
oc get clusterrolebindings | grep storage
echo

echo "2. Checking Security Context Constraints:"
oc get scc storage-scc -o yaml | grep -A 5 seLinuxContext
echo

echo "3. Checking Pod Security Standards:"
oc get namespaces -l pod-security.kubernetes.io/enforce
echo

echo "4. Checking Network Policies:"
oc get networkpolicies -n openshift-storage
oc get networkpolicies -n default
echo

echo "5. Checking Running Pods Security Context:"
oc get pods -o custom-columns=NAME:.metadata.name,NAMESPACE:.metadata.namespace,SECURITY-CONTEXT:.spec.securityContext.runAsUser --all-namespaces | grep -E "(secure|compliant)"
echo

echo "=== Audit Complete ==="
