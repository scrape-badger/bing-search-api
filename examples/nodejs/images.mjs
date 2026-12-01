// Search Bing Images with the ScrapeBadger Bing Search API.
//
// Run:  SCRAPEBADGER_API_KEY=your_key node examples/nodejs/images.mjs  (Node.js 18+)
// Docs: https://docs.scrapebadger.com/api-reference/endpoint/bing/images

const params = new URLSearchParams({
  query: 'golden gate bridge',
  market: 'en-US',
  count: '20',
});

const response = await fetch(`https://scrapebadger.com/v1/bing/images?${params}`, {
  headers: { 'X-API-Key': process.env.SCRAPEBADGER_API_KEY },
  signal: AbortSignal.timeout(120000),
});
if (!response.ok) {
  throw new Error(`HTTP ${response.status}: ${await response.text()}`);
}
console.log(JSON.stringify(await response.json(), null, 2));
