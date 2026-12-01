#!/usr/bin/env bash
# Search Bing with the ScrapeBadger Bing Search API.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bing/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bing/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=best crm software' \
  --data-urlencode 'market=en-US'
