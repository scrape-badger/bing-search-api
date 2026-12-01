// Search Bing in another market with the ScrapeBadger Bing Search API.
//
// The same endpoint with `market=de-DE`, so results, ads and related searches are the
// ones a searcher in Germany sees.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/search-market.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/bing/search

const params = new URLSearchParams({
  query: 'kaffeevollautomat test',
  market: 'de-DE',
});

const response = await fetch(`https://scrapebadger.com/v1/bing/search?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
