"""Search Bing in another market with the ScrapeBadger Bing Search API.

The same endpoint with `market=de-DE`, so results, ads and related searches are the ones
a searcher in Germany sees.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/search-market.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/bing/search
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/bing/search",
    headers={"X-API-Key": API_KEY},
    params={
        "query": "kaffeevollautomat test",
        "market": "de-DE",
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
