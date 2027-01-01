---
name: get-started
description: How to use the CoinMarketCal crypto events calendar connector in ChatGPT.
---

# Get started with CoinMarketCal

Sign in with your CoinMarketCal developer account when prompted. The connector is read-only: it finds crypto events, shows how an event changed, lists events that were removed, looks up coins and categories, and checks your API quota.

## Useful prompts

- What's next for Bitcoin?
- Which upcoming events mention "mainnet"?
- Is Solana tracked by CoinMarketCal, and how many upcoming events does it have?
- How much of my monthly API quota is left?

## Tips

- Prefer coin **slugs** (e.g. `ethereum`) over tickers; use `list_coins` when unsure.
- Event dates marked estimated use `displayedDate` (e.g. `Q2 2027`), not an exact time.
- On a 403, read the error message. If the plan does not include a filter or a sort, retry without it. If it does not include the tool, do not retry: tell the user.
