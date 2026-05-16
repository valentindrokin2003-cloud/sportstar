#!/bin/bash
# Firecrawl Search Wrapper
API_KEY="fc-821dc8af00124df3943e67899f5d8c96"
QUERY="$1"
LIMIT="${2:-5}"

if [ -z "$QUERY" ]; then
  echo "Usage: ./firecrawl-search.sh <query> [limit]"
  exit 1
fi

curl -s -X POST https://api.firecrawl.dev/v2/search \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"query\": \"$QUERY\", \"limit\": $LIMIT}" | python3 -m json.tool 2>/dev/null || cat
