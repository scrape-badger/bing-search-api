#!/usr/bin/env bash
# Search Bing Videos with the ScrapeBadger Bing Search API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/videos.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bing/videos

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bing/videos" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=espresso tutorial' \
  --data-urlencode 'market=en-US' \
  --data-urlencode 'count=20'
