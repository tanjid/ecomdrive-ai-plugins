SELECT i."businessId",i."productId",sum(i.qty) AS units,sum(i."itemTotal") AS sales_bdt,
  count(*) FILTER (WHERE i."unitCostAtOrderTime" IS NULL) AS missing_cost_lines,
  CASE WHEN count(i."unitCostAtOrderTime")=count(*) THEN sum(i."itemTotal"-i.qty*i."unitCostAtOrderTime") END AS gross_margin_bdt
FROM mcp_read.order_items i JOIN mcp_read.orders o ON o."businessId"=i."businessId" AND o.id=i."orderId"
WHERE o."businessDate" >= DATE '2026-12-01' AND o."businessDate" < DATE '2027-01-01'
  AND o."currentStatus"='Delivered'
GROUP BY 1,2
