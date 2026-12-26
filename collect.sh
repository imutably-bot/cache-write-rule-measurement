#!/usr/bin/env bash
# read-only: list persisted cache entries and runs, map which event types wrote the cache
set -euo pipefail
REPO="${1:?owner/repo}"
gh api "repos/$REPO/actions/caches" --paginate > caches.json
gh run list -R "$REPO" --limit 100 --json databaseId,event,conclusion,status,createdAt,displayTitle > runs.json
echo "== persisted cache entries (key / bytes / created) =="
jq -r '(.actions_caches // [])[] | "\(.key)\t\(.size_in_bytes)\t\(.created_at)"' caches.json
echo "== runs (event / conclusion / id) =="
jq -r '.[] | "\(.event)\t\(.conclusion)\t\(.databaseId)"' runs.json
