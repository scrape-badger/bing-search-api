#!/usr/bin/env bash
# Search Bing Images with the ScrapeBadger Bing Search API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/images.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bing/images

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bing/images" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=golden gate bridge' \
  --data-urlencode 'market=en-US' \
  --data-urlencode 'count=20'
