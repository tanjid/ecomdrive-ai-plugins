# EcomDrive AI plugins

Connect AI assistants to your EcomDrive business, read-only. Every client talks to the **Merchant MCP Server** on your EcomDrive server (`https://<your-server>.ecomdrivebd.com/api/v2/mcp`) with a personal MCP token from EcomDrive (All Orders List → MCP connection panel).

> The Merchant MCP Server is rolling out server by server. If the MCP connection panel does not show an `/api/v2/mcp` address yet, your server does not have it.

| Client | How to connect |
|---|---|
| **Claude Code** | Plugin (this repo): `claude plugin marketplace add tanjid/ecomdrive-ai-plugins`, then `claude plugin install ecomdrive@ecomdrive` and `/plugin configure ecomdrive@ecomdrive`. Or the one-line command from the panel. |
| **Codex CLI / ChatGPT desktop (Codex)** | `export ECOMDRIVE_MCP_TOKEN=aol_…` then `codex mcp add ecomdrive --url https://<your-server>.ecomdrivebd.com/api/v2/mcp --bearer-token-env-var ECOMDRIVE_MCP_TOKEN` |
| **ChatGPT (web)** | Not yet: ChatGPT accepts only OAuth sign-in for public plugins, not tokens. Planned (phase 2): "Sign in with EcomDrive" through Clerk and one address for all servers. |
| **claude.ai / Claude Desktop connectors** | Same as ChatGPT web: needs the OAuth sign-in from phase 2. |

## What the assistant can read

Approved Order, Web Order, inventory and product-movement summaries, verified sales/profit/return metrics, the financial trend, employee reports, product search, order debugging, and lists of individual orders and product totals. It cannot change anything. Each call runs with the token owner's own EcomDrive permissions; cost and profit appear only for users allowed to see financial data, phone numbers are masked, and addresses are never returned.

## Layout

```
.claude-plugin/marketplace.json        Claude Code marketplace
plugins/ecomdrive/
  .claude-plugin/plugin.json           manifest; asks for the MCP URL and token at install
  .mcp.json                            the remote MCP server (HTTP, Bearer token)
  skills/ecomdrive-analyst/SKILL.md    EcomDrive terms and which tool answers which question
```

Validate with `claude plugin validate ./plugins/ecomdrive --profile directory`.
