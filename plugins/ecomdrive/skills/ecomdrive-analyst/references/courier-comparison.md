# Courier comparison

Compare delivery hours, return rate and unpaid COD by courier and district. Show missing financial rows.

Check the connected catalog for these views and columns before using this example. Replace the example dates with the requested Dhaka dates, including the start and excluding the end.

```sql
WITH scoped_orders AS (
  SELECT id AS order_id,"businessId",district,"deliveryMethodId","currentStatus","deliveredAt","sendToCourier","grandTotal"
  FROM mcp_read.orders
  WHERE "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
    AND "currentStatus" NOT IN ('Cancelled','Pending_Cancel')
), financials AS (
  SELECT id AS financial_id,"businessId","orderId","courierPaid"
  FROM mcp_read.order_financials
)
SELECT o."businessId",o.district,d."deliveryMethodName",count(*) AS active_orders,
  avg(extract(epoch FROM o."deliveredAt"-o."sendToCourier")/3600)
    FILTER (WHERE o."currentStatus"='Delivered' AND o."deliveredAt">=o."sendToCourier") AS delivery_hours,
  avg((o."currentStatus" IN ('Returned','Pending_Return'))::int) AS return_rate,
  sum(o."grandTotal") FILTER (WHERE o."currentStatus" IN ('Delivered','Partial') AND NOT f."courierPaid") AS unpaid_cod_bdt,
  count(*) FILTER (WHERE f.financial_id IS NULL) AS missing_financials
FROM scoped_orders o LEFT JOIN mcp_read.delivery_methods d
  ON d."businessId"=o."businessId" AND d."deliveryMethodId"=o."deliveryMethodId"
LEFT JOIN financials f ON f."businessId"=o."businessId" AND f."orderId"=o.order_id
GROUP BY 1,2,3
```
