# EcomDrive AI Plugins

Connect AI assistants to your EcomDrive business, read-only. Every client talks to EcomDrive's **Merchant MCP Server** (`/api/v2/mcp`).

> The Merchant MCP Server is live across all EcomDrive production servers. For OAuth sign-in (`claude.ai`, Claude Code, and ChatGPT), use the unified endpoint `https://app.ecomdrivebd.com/api/v2/mcp` (accounts on other EcomDrive servers are relayed automatically). For personal tokens (Codex CLI / custom MCP clients), copy your host's `/api/v2/mcp` address from **All Orders List → MCP**.

See [`docs/CONNECT-GUIDE.md`](./docs/CONNECT-GUIDE.md) for a step-by-step merchant setup guide and starter prompts.

| Client | Auth | How to connect |
|---|---|---|
| **Claude Code** | OAuth 2.1 (or personal token via CLI) | Plugin (this repo): `claude plugin marketplace add tanjid/ecomdrive-ai-plugins`, then `claude plugin install ecomdrive@ecomdrive` and sign in via `/mcp`. Or copy the one-line token command from EcomDrive's MCP panel. |
| **Codex CLI / Codex app** | Personal MCP token (`aol_…`) | `export ECOMDRIVE_MCP_TOKEN=aol_…` then `codex mcp add ecomdrive --url https://<your-server>.ecomdrivebd.com/api/v2/mcp --bearer-token-env-var ECOMDRIVE_MCP_TOKEN` |
| **Claude (`claude.ai` / Desktop)** | OAuth 2.1 (Sign in with EcomDrive via Clerk) | Remote MCP connector URL: `https://app.ecomdrivebd.com/api/v2/mcp` |
| **ChatGPT (Apps Directory)** | OAuth 2.1 (Sign in with EcomDrive via Clerk) | Remote MCP server package in [`chatgpt/`](./chatgpt/) pointing to `https://app.ecomdrivebd.com/api/v2/mcp` |

## What the assistant can read

16 strictly read-only tools, 5 one-click MCP workflow prompts (`daily-briefing`, `triage-web-orders`, `restock-plan`, `return-audit`, `ad-roas-review`), and 3 live store-context resources (`ecomdrive://store/profile`, `ecomdrive://store/delivery-methods`, `ecomdrive://store/glossary`):

- **Executive & Ops Intelligence (v1.1.0):** Command Center daily/period briefing (`get_command_center_brief`), Smart Restock & dead-stock capital plan (`get_smart_restock_plan`), incoming Web Order fraud-check triage (`list_web_orders_with_fraud_check`), courier/district/return/COD audit (`get_courier_and_return_audit`), and Meta Ads true-ROAS optimization (`getMarketingActionList`).
- **Core Order, Inventory & Financial Reports:** Approved Order & Web Order summaries, product inventory & movement summaries, product search by name/SKU, verified sales/profit/return/cancellation/conversion metrics, daily/weekly financial trends, Approved/Web Order troubleshooting, and filtered `query_orders` / `query_products` lists.

It cannot approve, cancel, edit, or dispatch anything. Each call runs with the caller's own live EcomDrive permissions; cost, expense, COD money, and profit appear only when the user has financial visibility, customer phone numbers are masked, and full street addresses are never returned.

## Repository layout

```text
.claude-plugin/marketplace.json            Claude Code marketplace manifest
plugins/ecomdrive/                         Claude Code plugin bundle
  .claude-plugin/plugin.json               Manifest (v1.1.0)
  .mcp.json                                Remote MCP server config (OAuth 2.1 → https://app.ecomdrivebd.com/api/v2/mcp)
  .claude-plugin/icon.png                  512x512 plugin icon
  skills/ecomdrive-analyst/SKILL.md        EcomDrive domain terms & tool routing skill
chatgpt/                                   ChatGPT Apps Directory package source
  plugin.json                              Agent Plugins v1.0.2 manifest
  mcp.json                                 Remote MCP server (https://app.ecomdrivebd.com/api/v2/mcp)
  chatgpt-app-submission.json              OpenAI tool safety annotations & justifications
  assets/                                  512x512 & 128x128 icons
  skills/ecomdrive-analyst/SKILL.md        Analyst skill for OAuth sign-in
  build-zip.sh                             Builds dist/ecomdrive-chatgpt-plugin.zip
docs/CONNECT-GUIDE.md                      Merchant setup guide & starter prompts (ChatGPT, Claude, Claude Code, Codex)
docs/DIRECTORY-SUBMISSION.md               Submission copy, golden prompts & rollout checklist
```

## Validation & packaging

```bash
# Validate Claude Code plugin for Anthropic's official directory
claude plugin validate ./plugins/ecomdrive --profile directory
claude plugin validate .

# Build the ChatGPT Apps Directory ZIP (plugin.json at ZIP root)
./chatgpt/build-zip.sh
```
