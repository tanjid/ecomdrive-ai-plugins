# Stock restock

Estimate 14 days of stock cover using delivered units. Flag items with unknown demand.

Check the connected catalog for these views and columns before using this example. Replace the example dates with the requested Dhaka dates, including the start and excluding the end.

```sql
WITH demand AS (
  SELECT i."businessId",i."productId",sum(i."qty")::numeric/(DATE '2027-01-01'-DATE '2026-12-01') AS units_per_day
  FROM mcp_read.order_items i JOIN mcp_read.orders o ON o."id"=i."orderId" AND o."businessId"=i."businessId"
  WHERE o."businessDate" >= DATE '2026-12-01' AND o."businessDate" < DATE '2027-01-01'
    AND o."currentStatus"='Delivered' GROUP BY 1,2
)
SELECT p."businessId",p."id",p."name",p."stockQty",d."units_per_day",
  p."stockQty"/nullif(d."units_per_day",0) AS days_left,
  greatest(0,ceil(14*coalesce(d."units_per_day",0))-p."stockQty") AS restock_units
FROM mcp_read.products p LEFT JOIN demand d ON d."productId"=p."id" AND d."businessId"=p."businessId"
WHERE p."isActive" AND p."manageStock" ORDER BY restock_units DESC,p."id"
```
