# Product profit

Compare delivered line gross margins before overhead, using recorded costs at sale. Report missing costs.

Check the connected catalog for these views and columns before using this example. Replace the example dates with the requested Dhaka dates, including the start and excluding the end.

## SQL query

WITH delivered_orders AS (
  SELECT id AS order_id,"businessId"
  FROM mcp_read.orders
  WHERE "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
  AND "currentStatus"='Delivered'
)
SELECT i."businessId",i."productId",sum(i.qty) AS units,sum(i."itemTotal") AS sales_bdt,
  count(*) FILTER (WHERE i."unitCostAtOrderTime" IS NULL) AS missing_cost_lines,
  CASE WHEN count(i."unitCostAtOrderTime")=count(*) THEN sum(i."itemTotal"-i.qty*i."unitCostAtOrderTime") END AS gross_margin_bdt
FROM mcp_read.order_items i JOIN delivered_orders o ON o."businessId"=i."businessId" AND o.order_id=i."orderId"
GROUP BY 1,2
