#!/bin/bash

# Cron wrapper for backup-storage.sh
STORAGE_AUTOMATION_HOME="$HOME/storage-automation"
export KUBECONFIG="${KUBECONFIG:-$HOME/.kube/config}"

cd "$STORAGE_AUTOMATION_HOME" || exit 1
./scripts/backup-storage.sh templates/backup-config.yaml >> logs/cron-backup.log 2>&1
