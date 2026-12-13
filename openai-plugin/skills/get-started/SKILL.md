---
name: get-started
description: How to use the CoinMarketCal crypto events calendar connector in ChatGPT.
---

# CoinMarketCal — get started

Sign in with your CoinMarketCal developer account when prompted. The connector is read-only: it lists and fetches curated crypto events, coins, categories, removals, and your API quota.

## Useful prompts

- What's next for Bitcoin?
- Which upcoming events mention "mainnet"?
- Is Solana tracked by CoinMarketCal, and how many upcoming events does it have?
- How much of my monthly API quota is left?

## Tips

- Prefer coin **slugs** (e.g. `ethereum`) over tickers; use `list_coins` when unsure.
- Event dates marked estimated use `displayedDate` (e.g. `Q2 2026`) rather than an exact timestamp.
- If a filter or sort returns 403, retry without that filter or sort.
