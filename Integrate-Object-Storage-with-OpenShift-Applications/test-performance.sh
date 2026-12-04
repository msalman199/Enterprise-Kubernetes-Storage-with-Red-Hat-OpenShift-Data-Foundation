#!/bin/bash

APP_URL="http://$(oc get route s3-app-route -o jsonpath='{.spec.host}')"

echo "Testing S3 integration performance..."

# Store multiple objects
for i in {1..10}; do
    echo "Storing object $i..."
    curl -s -X POST "$APP_URL/store" \
      -H "Content-Type: application/x-www-form-urlencoded" \
      -d "key=test-object-$i&data=Test data for object number $i - $(date)"
done

echo "All objects stored. Retrieving objects..."

# Retrieve all objects
for i in {1..10}; do
    echo "Retrieving object $i..."
    curl -s "$APP_URL/retrieve?key=test-object-$i" | grep "Test data" || echo "Failed to retrieve object $i"
done

echo "Performance test completed."
