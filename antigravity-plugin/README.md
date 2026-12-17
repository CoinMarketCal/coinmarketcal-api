# CoinMarketCal

Curated cryptocurrency events calendar for Google Antigravity, powered by the [CoinMarketCal](https://coinmarketcal.com) MCP server (`https://coinmarketcal.com/mcp`).

CoinMarketCal has tracked crypto catalysts since 2017 — releases, exchange listings, hard forks, governance votes, regulatory deadlines, conferences, and more — across 14,000+ coins. Each event includes an editorial title, an exact or estimated date, linked coins, a public CoinMarketCal page with its original source and proof screenshot, and an impact score with rationale.

## Prerequisites

- A [CoinMarketCal developer account](https://coinmarketcal.com/developer).
- Sign in with OAuth 2.1 when prompted after installing the plugin — no API key to copy or paste.

## Included tools

Every tool is read-only (`readOnlyHint: true`):

| Tool | Description |
| --- | --- |
| `list_events` | List and filter upcoming or past crypto events by coin slug, category, date range, impact score, and keyword. |
| `get_event` | Fetch full details for a single event by ID, including source and proof links. |
| `get_event_history` | List every recorded version of an event since July 30, 2026 (Elite and Enterprise). |
| `list_coins` | Search tracked coins to resolve canonical slugs before filtering events. |
| `get_coin` | Check whether a coin slug is tracked and how many upcoming events it has. |
| `list_categories` | List editorial event categories (Release, Exchange, Fork, Conference, etc.). |
| `list_event_cancellations` | List recently removed or cancelled events. |
| `get_usage` | Check the connected workspace's active plan and remaining monthly API quota. |

## Use cases

Save a recurring briefing as a scheduled task or automation once the plugin is connected.

| Job | Prompt to paste |
| --- | --- |
| Daily portfolio briefing | `Every morning, brief me on upcoming events for Bitcoin, Ethereum, Solana, and Chainlink.` |
| Major catalysts and upgrades | `Which major catalysts are coming up? Any Ethereum upgrades planned?` |
| Airdrops and snapshots | `Which upcoming events mention airdrop, snapshot, or claim?` |
| Check a coin | `Is Solana tracked on CoinMarketCal? How many upcoming events does it have? Have any been cancelled recently? Show the source for the first one.` |

## Resources

- **Documentation:** [coinmarketcal.com/developer/docs/mcp](https://coinmarketcal.com/developer/docs/mcp)
- **Privacy policy:** [coinmarketcal.com/privacy-policy](https://coinmarketcal.com/privacy-policy)
- **Terms of service:** [coinmarketcal.com/terms-of-service](https://coinmarketcal.com/terms-of-service)
- **API terms:** [coinmarketcal.com/api-terms-of-service](https://coinmarketcal.com/api-terms-of-service)
- **Support:** [contact@coinmarketcal.com](mailto:contact@coinmarketcal.com)
