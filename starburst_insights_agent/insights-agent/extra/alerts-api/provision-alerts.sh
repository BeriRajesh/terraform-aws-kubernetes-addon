#!/bin/bash

PROTO=http
HOST=localhost:3000

echo "Creating folder \"Starburst Enterprise\""
curl -k -XPOST -u admin:admin \
  -H 'content-type: application/json' \
  -H 'X-Disable-Provenance: true' \
  -d @starburst_folder.json \
  ${PROTO}://${HOST}/api/folders

echo "Creating example alert for high coordinator CPU utilization"
curl -k -XPOST -u admin:admin \
  -H 'X-Disable-Provenance: true' \
  -H 'Content-Type: application/json' \
  -d @coordinator_cpu_alert.json \
  ${PROTO}://${HOST}/api/v1/provisioning/alert-rules

echo "Creating example alert for high coordinator memory utilization"
curl -k -XPOST -u admin:admin \
  -H 'X-Disable-Provenance: true' \
  -H 'Content-Type: application/json' \
  -d @coordinator_memory_alert.json \
  ${PROTO}://${HOST}/api/v1/provisioning/alert-rules