# Courier comparison

Compare delivery hours, return rate and unpaid COD by courier and district. Show missing financial rows.

Check the connected catalog for these views and columns before using this example. Replace the example dates with the requested Dhaka dates, including the start and excluding the end.

```sql
SELECT o."businessId",o."district",d."deliveryMethodName",count(*) AS active_orders,
  avg(extract(epoch FROM o."deliveredAt"-o."sendToCourier")/3600)
    FILTER (WHERE o."currentStatus"='Delivered' AND o."deliveredAt">=o."sendToCourier") AS delivery_hours,
  avg((o."currentStatus" IN ('Returned','Pending_Return'))::int) AS return_rate,
  sum(o."grandTotal") FILTER (WHERE o."currentStatus" IN ('Delivered','Partial') AND NOT f."courierPaid") AS unpaid_cod_bdt,
  count(*) FILTER (WHERE f."id" IS NULL) AS missing_financials
FROM mcp_read.orders o LEFT JOIN mcp_read.delivery_methods d
  ON d."businessId"=o."businessId" AND d."deliveryMethodId"=o."deliveryMethodId"
LEFT JOIN mcp_read.order_financials f ON f."businessId"=o."businessId" AND f."orderId"=o."id"
WHERE o."businessDate" >= DATE '2026-12-01' AND o."businessDate" < DATE '2027-01-01'
  AND o."currentStatus" NOT IN ('Cancelled','Pending_Cancel')
GROUP BY 1,2,3
```
