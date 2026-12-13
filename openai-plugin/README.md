# CoinMarketCal — ChatGPT plugin package

ZIP source for the OpenAI Plugins / ChatGPT directory submission (`com.coinmarketcal/events` MCP server).

## Build the ZIP

From this directory:

```bash
cd openai-plugin
zip -r ../coinmarketcal-chatgpt-plugin-1.2.0.zip plugin.json mcp.json assets skills
```

Upload `coinmarketcal-chatgpt-plugin-1.2.0.zip` at [platform.openai.com/plugins](https://platform.openai.com/plugins) → **Upload new or existing plugin**. Uploading from chatgpt.com only installs a personal plugin and does not start a directory review.

## Before upload

1. Demo video URL is set in `plugin.json` → `extensions.com.openai.review.demo_recording_url` (Google Drive, anyone-with-the-link).
2. Prepare an Elite developer demo account (no 2FA) for Review details — never put credentials in this ZIP.
3. After Connect in the portal, set `OPENAI_APPS_CHALLENGE` in the production app environment to the challenge token, redeploy, and confirm:

   ```bash
   curl -si https://coinmarketcal.com/.well-known/openai-apps-challenge | head -20
   ```

Auth is OAuth + CIMD against `https://coinmarketcal.com/mcp` (see `mcp.json`).
