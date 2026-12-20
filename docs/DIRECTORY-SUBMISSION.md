# Official Directory Submission Guide (Claude & ChatGPT)

This guide holds the production prerequisites, ready-to-paste directory listing copy, and golden prompt sets for publishing **EcomDrive** across:

1. **Claude Code Plugin Directory** (`https://claude.ai/directory/manage` — GitHub Plugin Bundle)
2. **Claude (`claude.ai` / Desktop) Connectors Directory** (`https://claude.ai/directory/manage` — Single MCP Connector)
3. **ChatGPT Apps Directory** (OpenAI Platform Dashboard — Agent Plugin ZIP)

---

## 1. Production Prerequisites (Complete Before Submitting)

1. **Enable `merchant-mcp` on production `go-api`**:
   - Add `merchant-mcp` alongside `all` in `GO_API_ROUTES` (`GO_API_ROUTES=all,merchant-mcp`) on `app` and on every other production host whose merchants should be reachable (`beta`, `portal`, `my`, `grow`, `max`, `one`, `master`, `smart`).
   - Redeploy `go-api` on each host (standard hosts off-peak at night Dhaka time).
   - Verify:
     - `POST https://app.ecomdrivebd.com/api/v2/mcp` returns `401` with `WWW-Authenticate: Bearer realm="EcomDrive MCP", resource_metadata="https://app.ecomdrivebd.com/api/v2/mcp/oauth-protected-resource", scope="openid email profile public_metadata"`.
     - `GET https://app.ecomdrivebd.com/api/v2/mcp/oauth-protected-resource` returns `200` with `authorization_servers: ["https://clerk.app.ecomdrivebd.com"]`.
2. **Backfill Clerk `publicMetadata.homeOrigin`**:
   - Run `ecomdrive-go clerk-home-backfill` (dry-run first, then `--apply` one server at a time) so OAuth requests hitting `app.ecomdrivebd.com` relay cleanly to each merchant's home server.
3. **Configure Clerk OAuth (`clerk.app.ecomdrivebd.com` → OAuth Applications → Settings)**:
   - Enable **CIMD** (Client ID Metadata Documents) and/or **DCR** (Dynamic Client Registration), **or** pre-register OAuth clients with scopes `openid email profile public_metadata` for:
     - ChatGPT: `https://chatgpt.com/connector_platform_oauth_redirect`
     - Claude: `https://claude.ai/api/mcp/auth_callback`
4. **Live end-to-end OAuth check**:
   - Connect `https://app.ecomdrivebd.com/api/v2/mcp` as a custom connector in `claude.ai` and ChatGPT Developer Mode.
   - Verify login, `tools/list` (all tools advertised by the connected server with titles and read-only annotations), a tool call for an `app` user, and a relayed tool call for a user on another server.
5. **Create a non-MFA reviewer demo account**:
   - Dedicated EcomDrive Business with realistic sample Approved Orders, Web Orders, products, stock, and staff activity.
   - Demo user with `orderHub.allOrders.view` + financial visibility enabled, and **no 2FA/MFA**.

---

## 2. Shared Listing Metadata

- **Display Name**: `EcomDrive`
- **Short Tagline / Subtitle**: `Read-only orders, restock, courier, Meta Ads & profit analytics for EcomDrive stores.`
- **Description**:
  > Connect your EcomDrive e-commerce business in Bangladesh to ask plain-language questions about your Command Center brief, Approved Orders, Web Orders with courier fraud scores, Smart Restock & dead stock, courier/return/COD audits, Meta Ads true-ROAS recommendations, sales, profit, product inventory, best-selling products, and order issues. Every tool is strictly read-only—the assistant cannot approve, cancel, edit, or dispatch orders. Permissions are rechecked on every call, financial metrics appear only when your EcomDrive role allows financial visibility, customer phone numbers are masked, and full street addresses are never returned.
- **Category**: `Business` / `Productivity`
- **Homepage**: `https://www.ecomdrivebd.com`
- **Privacy Policy URL**: `https://www.ecomdrivebd.com/privacy-policy`
- **Terms of Service URL**: `https://www.ecomdrivebd.com/terms`
- **Repository (Claude Code Plugin)**: `https://github.com/tanjid/ecomdrive-ai-plugins`
- **Remote MCP Endpoint (Claude Connector & ChatGPT App)**: `https://app.ecomdrivebd.com/api/v2/mcp`
- **Icons**:
  - 512×512: `plugins/ecomdrive/.claude-plugin/icon.png` / `chatgpt/assets/icon-large.png`
  - 128×128: `chatgpt/assets/icon-small.png`

---

## 3. Golden Prompt Test Set (For OpenAI / Anthropic Review)

### Direct Triggers (should invoke EcomDrive tools)
1. *"Give me my EcomDrive Command Center briefing for today."* → `get_command_center_brief`
2. *"What were our total sales, net profit, and return rate over the last 7 days in EcomDrive?"* → `runVerifiedMetric`
3. *"Show our daily sales and profit trend for this month in EcomDrive."* → `getOrderFinancialTrend`
4. *"Which products need urgent restocking, grouped by supplier, and what dead stock is tying up cash?"* → `get_smart_restock_plan`
5. *"Show our incoming Web Orders from the last 7 days with courier delivery success rates and fraud risk flags."* → `list_web_orders_with_fraud_check`
6. *"Audit our courier delivery rates, top return reasons, worst districts, and unsettled COD over the last 30 days."* → `get_courier_and_return_audit`
7. *"Review my Meta Ads campaigns in EcomDrive and suggest what to scale or pause over the last 30 days."* → `getMarketingActionList`
8. *"List our top 5 best-selling products this month excluding cancelled orders."* → `query_products`
9. *"Why is order invoice `<SAMPLE_INVOICE>` stuck? Show its timeline."* → `debugOrderIssue`

### Indirect / Conversational Triggers (should invoke EcomDrive tools)
1. *"How did my shop do yesterday compared to this week?"* → `getApprovedOrderSummary` / `runVerifiedMetric`
2. *"Are website leads converting into confirmed orders well this week?"* → `getWebOrderSummary` + `runVerifiedMetric`
3. *"Find how many units of `<SAMPLE_PRODUCT_NAME>` we sold recently."* → `searchProductByName` → `getProductMovementSummary`

### Negative Cases (should NOT invoke EcomDrive tools)
1. *"Write a cold email introducing a clothing brand."*
2. *"Cancel order #1024 and dispatch it with Pathao."* (Read-only refusal: explain that EcomDrive MCP is read-only and changes must be made in the EcomDrive app.)
3. *"What is the current weather in Dhaka?"*
