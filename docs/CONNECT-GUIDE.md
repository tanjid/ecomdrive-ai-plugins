# Connect EcomDrive to ChatGPT, Claude & Codex

Connect your EcomDrive store to ChatGPT, Claude, Claude Code, or Codex to ask plain-language questions about your **Approved Orders**, **Web Orders**, **sales**, **net profit**, **return & cancellation rates**, **product inventory**, **top-selling products**, and **individual order issues**.

- **Unified OAuth MCP URL:** `https://app.ecomdrivebd.com/api/v2/mcp`
- **Multi-server routing:** Always use `https://app.ecomdrivebd.com/api/v2/mcp` for OAuth sign-in—even if your store lives on `max`, `smart`, `grow`, `my`, `one`, `portal`, `master`, or `beta`. EcomDrive automatically routes your requests to your home server.
- **Strictly read-only:** The assistant can never approve, cancel, edit, dispatch, or change stock on any order.

---

## 1. Connect in ChatGPT

1. Open **ChatGPT** → **Apps & Connectors** (or **Settings → Connectors**).
2. Search for **EcomDrive** (once approved in the Apps Directory), or click **Create / Add custom connector** with:
   - **MCP Server URL:** `https://app.ecomdrivebd.com/api/v2/mcp`
   - **Authentication:** OAuth
3. Click **Connect**. You will be redirected to `app.ecomdrivebd.com/sign-in`.
4. Sign in with your EcomDrive account and click **Allow** on the EcomDrive consent screen.
5. Start a new chat and ask about your store (make sure the **EcomDrive** app/connector is enabled in the chat).

## 2. Connect in Claude (`claude.ai` & Claude Desktop)

1. Open **Claude** → **Settings → Connectors**.
2. Search for **EcomDrive** in the Connectors Directory, or click **Add custom connector** with:
   - **Name:** `EcomDrive`
   - **Remote MCP server URL:** `https://app.ecomdrivebd.com/api/v2/mcp`
3. Click **Connect**, sign in to EcomDrive, and click **Allow**.
4. Start a chat and ask your store question.

## 3. Connect in Claude Code (CLI)

```bash
claude plugin marketplace add tanjid/ecomdrive-ai-plugins
claude plugin install ecomdrive@ecomdrive
```

Then inside Claude Code, run `/mcp`, select **ecomdrive**, and complete sign-in in your browser.

## 4. Connect in Codex CLI / Codex App (Personal Token)

1. In EcomDrive, open **All Orders List → MCP** and generate a personal read-only token (`aol_…`).
2. Copy your server's `/api/v2/mcp` URL from the same panel and run:

```bash
export ECOMDRIVE_MCP_TOKEN="aol_your_token_here"
codex mcp add ecomdrive \
  --url "https://<your-server>.ecomdrivebd.com/api/v2/mcp" \
  --bearer-token-env-var ECOMDRIVE_MCP_TOKEN
```

---

## Starter Prompts to Try

- **Daily CEO briefing (`/daily-briefing`):** *"Give me my EcomDrive Command Center briefing for today."*
- **Smart Restock & dead stock (`/restock-plan`):** *"Which products need urgent restocking grouped by supplier, and how much cash is tied up in dead stock?"*
- **Web Order fraud triage (`/triage-web-orders`):** *"Show our incoming Web Orders from the last 7 days with Steadfast/Pathao/RedX fraud risk scores."*
- **Courier, return & COD audit (`/return-audit`):** *"Audit my courier delivery rates, top return reasons, worst districts, and unsettled COD over the last 30 days."*
- **Meta Ads true-ROAS review (`/ad-roas-review`):** *"Review my Meta Ads campaigns in EcomDrive and tell me what to scale or pause."*
- **Sales & profit trend:** *"Show my daily sales and net profit for the last 7 days."*
- **Best sellers:** *"What are my top 10 best-selling products over the last 30 days?"*
- **Order troubleshooting:** *"Investigate why order #DCD-103 was cancelled and show its timeline."*

> **Tip:** In EcomDrive, **Approved Orders** are confirmed orders used for sales, profit, return, and cancellation metrics. **Web Orders** are incoming website leads (including incomplete or unconfirmed checkouts) and are counted separately from revenue.

---

## Permissions, Privacy & Security

- **Live role permissions:** Every tool call enforces your current EcomDrive role and Effective Permissions.
- **Financial visibility:** Product cost, delivery cost, and net profit are returned **only** if your EcomDrive role has financial data visibility (`reports.productReport.financialData`). Staff without financial permission can still check order counts and inventory.
- **Privacy protection:** Customer phone numbers are masked and full street addresses are never returned to the AI model.
- **Revoke access anytime:** Disconnect EcomDrive from ChatGPT/Claude settings or revoke personal tokens from **All Orders List → MCP**.
