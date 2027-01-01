# CoinMarketCal API

Official examples for the [CoinMarketCal](https://coinmarketcal.com) API and MCP server.

CoinMarketCal is a crypto events calendar. Each event has a date, the coins it affects, an editorial category, an impact score and the source it comes from. The same data is available through a REST API and an MCP server for AI agents.

- **Get an API key:** [coinmarketcal.com/developer](https://coinmarketcal.com/developer) (free tier available)
- **Documentation:** [coinmarketcal.com/developer/docs](https://coinmarketcal.com/developer/docs)
- **OpenAPI spec:** [openapi.json](https://coinmarketcal.com/developer/docs/openapi.json)
- **MCP server:** `https://coinmarketcal.com/mcp` ([setup guide](https://coinmarketcal.com/developer/docs/mcp), [MCP Registry](https://registry.modelcontextprotocol.io/v0/servers?search=com.coinmarketcal/events): `com.coinmarketcal/events`)

## Quick start

Every request sends your key in the `x-api-key` header.

```bash
curl -s "https://api.coinmarketcal.com/v2/events?coins=ethereum&limit=5" \
  -H "x-api-key: $COINMARKETCAL_API_KEY"
```

Each event looks like this. Fields outside your plan are `null` or left out; the [Events reference](https://coinmarketcal.com/developer/docs/events) lists the plan of each one.

```json
{
  "id": "48291",
  "slug": "ethereum-pectra-upgrade",
  "url": "https://coinmarketcal.com/event/ethereum-pectra-upgrade",
  "title": "Ethereum Pectra Upgrade",
  "description": "The Pectra upgrade activates on Ethereum mainnet, bundling EIP-7702 account abstraction, validator-consolidation changes, and increased blob throughput for rollups.",
  "date": "2026-05-06T12:00:00Z",
  "dateEnd": "",
  "dateType": "date",
  "isEstimated": false,
  "displayedDate": "06 May 2026",
  "categories": ["Release"],
  "coins": [
    {
      "slug": "ethereum",
      "symbol": "eth",
      "name": "Ethereum",
      "coingeckoId": "ethereum",
      "tradingViewSymbol": "BINANCE:ETHUSDT"
    }
  ],
  "impact": 8.5,
  "impactPolarity": "positive",
  "impactSummary": "Pectra directly touches wallet UX, rollup economics, and validator income across the Ethereum ecosystem.",
  "sourceUrl": "https://blog.ethereum.org/2026/02/12/pectra-mainnet-activation",
  "snapshotUrl": "https://d32bfp67k1q0s7.cloudfront.net/eth-pectra.png",
  "lastVerifiedAt": "2026-04-19T09:00:00Z",
  "publishedAt": "2026-02-12T14:22:00Z",
  "sourcePublishedAt": "2026-02-12T14:19:42Z",
  "timingType": "scheduled",
  "eventTimeUtc": "2026-05-06T10:05:00Z",
  "unlock": null,
  "createdAt": "2026-02-12T14:22:00Z",
  "updatedAt": "2026-04-19T09:00:00Z"
}
```

When `isEstimated` is `true`, `date` is a deadline or the end of a window, not an exact day. Show `displayedDate` to your users (for example `Q2 2026` or `By 30 May 2026`).

## Use it from an AI agent (MCP)

The MCP server exposes the read endpoints of the API as tools (`list_events`, `get_event`, `list_coins`, …). Event results include the `url` of the event page on coinmarketcal.com. Auth is either an `x-api-key` header (Grok Build, Claude Desktop via `mcp-remote`, …) or OAuth 2.1 (ChatGPT, claude.ai, Google Antigravity). Both paths use the same workspace quota as the REST API.

| Client | Configuration |
|---|---|
| Google Antigravity | [`mcp/antigravity.sh`](mcp/antigravity.sh) / [`antigravity-plugin/`](antigravity-plugin) |
| Claude Code | [`mcp/claude-code.sh`](mcp/claude-code.sh) |
| Grok Build (formerly Cursor), VS Code and clients using `mcpServers` | [`mcp/mcp.json`](mcp/mcp.json) |
| Codex CLI | [`mcp/codex.toml`](mcp/codex.toml) |
| Claude Desktop and clients without remote HTTP support | [`mcp/mcp-remote.json`](mcp/mcp-remote.json) |

Replace `YOUR_API_KEY` with your key.

## Examples

| Example | What it does |
|---|---|
| [`examples/curl.sh`](examples/curl.sh) | List upcoming events, read one event and its change history, look up a coin |
| [`examples/python/upcoming_events.py`](examples/python/upcoming_events.py) | Fetch every upcoming event for a coin, page by page |
| [`examples/javascript/upcoming-events.mjs`](examples/javascript/upcoming-events.mjs) | Same with Node.js 18+ (`fetch`) |
| [`examples/webhooks/`](examples/webhooks) | Verify the `CMC-Signature` header of a webhook delivery (Node.js, Python, PHP) |

## Data and license

The code in this repository is released under the [MIT license](LICENSE). The CoinMarketCal data you access with it is governed by the [API Terms of Service](https://coinmarketcal.com/api-terms-of-service).

## Support

Questions about the API: [api@coinmarketcal.com](mailto:api@coinmarketcal.com).
