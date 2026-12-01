// List markets with the ScrapeBadger Bing Search API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/markets.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/bing/list-markets

const response = await fetch('https://scrapebadger.com/v1/bing/markets', {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
