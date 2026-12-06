# Disaster Recovery Runbook for OpenShift Data Foundation

## Emergency Contacts
- Platform Team: platform-team@company.com
- Storage Team: storage-team@company.com
- On-call: +1-555-0123

## Recovery Procedures

### 1. Assess the Situation
```bash
# Check cluster status
oc get nodes
oc get pods -n openshift-storage

# Check backup infrastructure
oc get pods -n openshift-adp
oc get backup -n openshift-adp
