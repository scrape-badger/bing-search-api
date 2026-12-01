#!/usr/bin/env bash
# Search Bing News with the ScrapeBadger Bing Search API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/news.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bing/news

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bing/news" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=electric vehicles' \
  --data-urlencode 'market=en-US' \
  --data-urlencode 'freshness=week'
