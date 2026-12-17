---
name: crypto-events
description: >-
  Look up upcoming or past cryptocurrency events, catalysts, releases, listings,
  and cancellations on CoinMarketCal. Use when the user asks what is next for a
  coin, searches crypto catalysts by keyword or category, or checks their
  CoinMarketCal API quota.
license: MIT
---

# CoinMarketCal crypto events

Use the bundled `coinmarketcal` MCP server to answer questions about dated, sourced cryptocurrency events. Every tool is read-only and shares the connected workspace's API quota.

## Workflow

1. **Resolve coin slugs first**: Tickers collide across assets (for example, multiple projects share the same symbol). Call `list_coins` with `q` before filtering `list_events` by `coins`.
2. **Use `displayedDate` for estimated dates**: When `isEstimated` is `true`, `date` represents a deadline or the end of a window rather than an exact timestamp. Present `displayedDate` (such as `Q2 2026` or `By 30 May 2026`) to the user. State a time of day only from `eventTimeUtc`, when it is not `null`.
3. **Link to the source page**: Include each event's `url` (its CoinMarketCal public page with original source and proof screenshot) when summarizing catalysts.
4. **Read changes with `get_event_history`**: It returns every recorded version of an event since July 30, 2026 (Elite and Enterprise).
5. **Handle plan-gated filters gracefully**: If a filter or sort (such as impact score or category) returns `403`, retry the query without that filter or sort and explain the narrower result factually.
6. **Respect scope**: CoinMarketCal provides curated calendar events, not live market prices, trading execution, or general news headlines. Do not call tools for prices or trades.
