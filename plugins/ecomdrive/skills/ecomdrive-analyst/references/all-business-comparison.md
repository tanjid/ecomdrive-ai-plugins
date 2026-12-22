# All business comparison

Use all_owned_businesses. Compare sales and dashboard estimated profit with one row per business and a total. Flag missing financials.

Check the connected catalog for these views and columns before using this example. Replace the example dates with the requested Dhaka dates, including the start and excluding the end.

```sql
WITH scoped_orders AS (
  SELECT id AS order_id,"businessId","currentStatus","orderSalesValue"
  FROM mcp_read.orders
  WHERE "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
    AND ("currentStatus" IN ('Pending','RTS','Shipped','Delivered','Partial','Returned','Pending_Return') OR "currentStatus"::text ~ '^Custom_Active_([1-9]|10)$')
), scoped_financials AS (
  SELECT id AS financial_id,"businessId","orderId","collectedAmount","totalProductCost","totalPrice","deliveryCost"
  FROM mcp_read.order_financials
), orders_per_business AS (
  SELECT o."businessId",count(*) FILTER (WHERE o."currentStatus" NOT IN ('Returned','Pending_Return')) AS orders,
    sum(o."orderSalesValue") FILTER (WHERE o."currentStatus" NOT IN ('Returned','Pending_Return')) AS sales,
    count(*) FILTER (WHERE f.financial_id IS NULL) AS missing_financials,
    count(f.financial_id) FILTER (WHERE o."currentStatus" NOT IN ('Returned','Pending_Return')) AS profit_orders,
    sum(CASE WHEN o."currentStatus" IN ('Returned','Pending_Return') THEN coalesce(f."collectedAmount",0)
             WHEN o."currentStatus"='Partial' THEN o."orderSalesValue"-f."totalProductCost"
             ELSE f."totalPrice"-f."totalProductCost" END - f."deliveryCost") AS contribution
  FROM scoped_orders o LEFT JOIN scoped_financials f ON f."businessId"=o."businessId" AND f."orderId"=o.order_id
  GROUP BY 1
), entries AS (
  SELECT "businessId",amount FROM mcp_read.incomes WHERE "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
  UNION ALL
  SELECT "businessId",-amount FROM mcp_read.expenses WHERE "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
), net AS (SELECT "businessId",sum(amount) AS amount FROM entries GROUP BY 1)
SELECT b."businessId",CASE WHEN grouping(b."businessId")=1 THEN 'Total' ELSE max(b."businessName") END AS business,
  sum(coalesce(o.orders,0)) AS orders,sum(coalesce(o.sales,0)) AS sales_bdt,
  sum(coalesce(o.profit_orders,0)) AS profit_orders,
  sum(coalesce(o.contribution,0)+coalesce(n.amount,0)) AS estimated_profit_bdt,
  sum(coalesce(o.missing_financials,0)) AS missing_financials
FROM mcp_read.businesses b LEFT JOIN orders_per_business o ON o."businessId"=b."businessId"
LEFT JOIN net n ON n."businessId"=b."businessId"
GROUP BY ROLLUP(b."businessId") ORDER BY grouping(b."businessId"),business
```
