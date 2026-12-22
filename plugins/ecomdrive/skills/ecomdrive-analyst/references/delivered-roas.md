# Delivered ROAS

Check getMarketingActionList with refreshMode auto first. Compare Meta campaign spend with delivered revenue by approved date. Flag partial or missing days and do not rank incomplete campaigns.

Check the connected catalog for these views and columns before using this example. Replace the example dates with the requested Dhaka dates, including the start and excluding the end.

```sql
WITH days AS (
  SELECT generate_series(DATE '2026-12-01'::timestamp,DATE '2027-01-01'::timestamp-interval '1 day',interval '1 day')::date AS report_day
), coverage AS (
  SELECT "businessId","businessDate",bool_or("dayStatus"='missing') AS missing,
    bool_or("dayStatus"='partial') AS partial
  FROM mcp_read.ad_coverage_daily WHERE platform='meta'
    AND "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
  GROUP BY 1,2
), gaps AS (
  SELECT b."businessId",count(*) FILTER (WHERE coalesce(c.missing,true)) AS missing_days,
         count(*) FILTER (WHERE c.partial AND NOT c.missing) AS partial_days
  FROM mcp_read.businesses b CROSS JOIN days d LEFT JOIN coverage c
    ON c."businessId"=b."businessId" AND c."businessDate"=d.report_day GROUP BY 1
), ads AS (
  SELECT "businessId","campaignId",sum("spendBdt") AS spend,
    bool_or("dayStatus"<>'complete' OR "spendBdt" IS NULL) AS incomplete,max("refreshedAt") AS refreshed
  FROM mcp_read.meta_ads_daily
  WHERE "entityLevel"='CAMPAIGN' AND "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
  GROUP BY 1,2
), delivered_orders AS (
  SELECT id AS order_id,"businessId","orderSalesValue"
  FROM mcp_read.orders
  WHERE "currentStatus"='Delivered'
    AND "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
), revenue AS (
  SELECT a."businessId",a."campaignId",count(*) AS delivered,sum(o."orderSalesValue") AS sales
  FROM mcp_read.ad_attribution a JOIN delivered_orders o ON o."businessId"=a."businessId" AND o.order_id=a."orderId"
  WHERE a.platform='meta' AND a."campaignId" IS NOT NULL
  GROUP BY 1,2
)
SELECT g."businessId",k."campaignId",g.missing_days,g.partial_days,coalesce(a.incomplete,true) AS incomplete,a.refreshed,
  a.spend AS spend_bdt,coalesce(r.delivered,0) AS delivered,coalesce(r.sales,0) AS sales_bdt,
  CASE WHEN g.missing_days+g.partial_days=0 AND NOT a.incomplete THEN coalesce(r.sales,0)/nullif(a.spend,0) END AS delivered_roas
FROM gaps g LEFT JOIN (
  SELECT "businessId","campaignId" FROM ads
  UNION SELECT "businessId","campaignId" FROM revenue
) k ON k."businessId"=g."businessId"
LEFT JOIN ads a ON a."businessId"=k."businessId" AND a."campaignId"=k."campaignId"
LEFT JOIN revenue r ON r."businessId"=k."businessId" AND r."campaignId"=k."campaignId"
```
