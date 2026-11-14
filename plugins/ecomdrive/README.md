# EcomDrive for Claude

Ask Claude about your EcomDrive business in plain language: today's orders, delivered and returned counts, sales and profit for a period, best-selling products, low stock, employee rankings, or why a particular order is stuck. Everything is read-only: Claude can look, but it cannot approve, cancel or edit anything.

## Install in Claude Code

```bash
claude plugin marketplace add tanjid/ecomdrive-ai-plugins
claude plugin install ecomdrive@ecomdrive
```

Then run `/plugin configure ecomdrive@ecomdrive` in a Claude Code session and paste two values from EcomDrive (All Orders List → MCP connection panel):

1. **EcomDrive MCP URL**, for example `https://portal.ecomdrivebd.com/api/v2/mcp`
2. **EcomDrive MCP token** (starts with `aol_`; shown once when you create it)

Check the connection with `/mcp`: `ecomdrive` should show as connected.

## Without the plugin

The same panel has a **Copy Claude Code command** button that connects in one step:

```bash
claude mcp add --transport http ecomdrive https://portal.ecomdrivebd.com/api/v2/mcp --header "Authorization: Bearer aol_…"
```

## Privacy and access

The token reads one Business with your own EcomDrive permissions, which are rechecked on every request. Cost and profit appear only if you may see financial data. Customer phone numbers are masked and addresses are never returned. Tokens expire after 90 days and can be revoked in the same panel at any time. Privacy policy: https://www.ecomdrivebd.com/privacy-policy
