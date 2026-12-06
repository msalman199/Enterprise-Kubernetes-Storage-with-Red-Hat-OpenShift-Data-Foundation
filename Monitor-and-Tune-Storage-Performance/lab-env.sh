#!/bin/bash
# Reusable environment loader for Lab 19
export CEPH_MGR_POD=$(oc get pods -n openshift-storage -l app=rook-ceph-mgr -o jsonpath='{.items[0].metadata.name}')
export CEPH_MGR_DEPLOY="deployment/$(oc get deployment -n openshift-storage -l app=rook-ceph-mgr -o jsonpath='{.items[0].metadata.name}')"
echo "CEPH_MGR_POD=$CEPH_MGR_POD"
echo "CEPH_MGR_DEPLOY=$CEPH_MGR_DEPLOY"
