#!/usr/bin/env bash
# Search Bing in another market with the ScrapeBadger Bing Search API.
# The same endpoint with `market=de-DE`, so results, ads and related searches are the
# ones a searcher in Germany sees.
# Run:  SCRAPEBADGER_API_KEY=your_key bash examples/curl/search-market.sh
# Docs: https://docs.scrapebadger.com/api-reference/endpoint/bing/search

curl -sS --max-time 120 -G "https://scrapebadger.com/v1/bing/search" \
  -H "X-API-Key: $SCRAPEBADGER_API_KEY" \
  --data-urlencode 'query=kaffeevollautomat test' \
  --data-urlencode 'market=de-DE'
