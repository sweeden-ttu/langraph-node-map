#!/bin/bash

set -e

REPO_DIR="$HOME/projects/langraph-node-map"
LOG_FILE="$REPO_DIR/sync.log"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOG_FILE"
}

log "Starting daily GitHub sync"

cd "$REPO_DIR" || exit 1

if git rev-parse --git-dir > /dev/null 2>&1; then
    log "Git repository detected"
    git fetch origin
    log "Fetched latest changes"
else
    log "Not a git repository, skipping git operations"
fi

log "Daily sync completed"
