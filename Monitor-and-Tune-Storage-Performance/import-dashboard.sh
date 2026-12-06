#!/bin/bash
GRAFANA_URL="https://$(oc get route grafana -n openshift-monitoring -o jsonpath='{.spec.host}')"
GRAFANA_TOKEN=$(oc create token grafana -n openshift-monitoring 2>/dev/null || oc serviceaccounts get-token grafana -n openshift-monitoring)

curl -sk -X POST \
  -H "Authorization: Bearer $GRAFANA_TOKEN" \
  -H "Content-Type: application/json" \
  -d @storage-dashboard.json \
  "$GRAFANA_URL/api/dashboards/db"
