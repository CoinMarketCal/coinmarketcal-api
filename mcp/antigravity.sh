#!/bin/sh
# Adds the CoinMarketCal MCP server to Google Antigravity (OAuth sign-in).
# For header-based auth instead of OAuth, append: -H "x-api-key: YOUR_API_KEY"
agy mcp add --type http coinmarketcal https://coinmarketcal.com/mcp
