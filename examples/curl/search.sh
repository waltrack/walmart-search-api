#!/usr/bin/env bash
# Search Walmart – cURL example
# Usage: WALTRACK_API_KEY=your-key bash search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://www.waltrack.dev/api/v1/search" \
  -H "Authorization: Bearer ${WALTRACK_API_KEY}" \
  --data-urlencode 'query=wireless earbuds' \
  --data-urlencode marketplace=com
