"""Search Bing Images with the ScrapeBadger Bing Search API.

Run:  SCRAPEBADGER_API_KEY=your_key python examples/python/images.py
Docs: https://docs.scrapebadger.com/api-reference/endpoint/bing/images
"""

import json
import os

import requests

API_KEY = os.environ["SCRAPEBADGER_API_KEY"]

response = requests.get(
    "https://scrapebadger.com/v1/bing/images",
    headers={"X-API-Key": API_KEY},
    params={
        "query": "golden gate bridge",
        "market": "en-US",
        "count": 20,
    },
    timeout=120,
)
response.raise_for_status()
print(json.dumps(response.json(), indent=2, ensure_ascii=False))
