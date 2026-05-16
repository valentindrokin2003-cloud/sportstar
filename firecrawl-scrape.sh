#!/bin/bash
# Firecrawl Scrape Wrapper
API_KEY="fc-821dc8af00124df3943e67899f5d8c96"
URL="$1"

if [ -z "$URL" ]; then
  echo "Usage: ./firecrawl-scrape.sh <url>"
  exit 1
fi

curl -s -X POST https://api.firecrawl.dev/v2/scrape \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"url\": \"$URL\", \"formats\": [\"markdown\"]}" | python3 -m json.tool 2>/dev/null || cat
