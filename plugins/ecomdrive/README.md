# EcomDrive for Claude

Ask Claude about your EcomDrive business in plain language: daily Command Center briefings, Approved Orders, Web Order lead triage with courier fraud risk, Smart Restock reorder plans, courier delivery and return audits, unsettled COD, Meta Ads ROAS, sales, profit, products, inventory, and order troubleshooting.

Everything is strictly read-only: Claude can inspect your live store data, but it cannot approve, cancel, edit, or dispatch anything.

## Connecting your EcomDrive account

In Claude Code, install from the EcomDrive marketplace.

```text
/plugin install ecomdrive --marketplace tanjid/ecomdrive-ai-plugins
```

Sign in with your EcomDrive account when prompted via OAuth. Reports default to your active business. On servers with multi-business reporting, founders can select several owned businesses or compare them all. Employee reporting and finance require separate permissions.

Reporting features depend on your server’s catalog and permissions. The analyst checks available views before using the nine included SQL recipes.

## What you can ask

- "Give me my EcomDrive daily Command Center briefing for today."
- "What were our total sales, profit, and return rate over the last 7 days?"
- "Which products need urgent restocking, and how much capital is tied up in dead stock?"
- "Show incoming Web Orders from the last 7 days with courier delivery risk flags."
- "Audit our courier delivery rates, top return reasons, worst districts, and unsettled COD for the last 30 days."
- "Which Meta Ads campaigns should we scale or pause based on verified sales?"
- "Why is order #12345 stuck?"

## Privacy and access

Every request runs under your own EcomDrive account permissions, rechecked live on each call. Cost, expense, COD, and profit figures appear only if your role has financial visibility in EcomDrive. Customer phone numbers are masked and full street addresses are never returned.

Read our [Privacy Policy](https://www.ecomdrivebd.com/privacy-policy) and [Terms of Service](https://www.ecomdrivebd.com/terms).
