# Stock restock

Estimate 14 days of stock cover using delivered units. Flag items with unknown demand.

Check the connected catalog for these views and columns before using this example. Replace the example dates with the requested Dhaka dates, including the start and excluding the end.

## SQL query

WITH delivered_orders AS (
  SELECT id AS order_id,"businessId"
  FROM mcp_read.orders
  WHERE "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
  AND "currentStatus"='Delivered'
), demand AS (
  SELECT i."businessId",i."productId",sum(i.qty)::numeric/(DATE '2027-01-01'-DATE '2026-12-01') AS units_per_day
  FROM mcp_read.order_items i JOIN delivered_orders o ON o.order_id=i."orderId" AND o."businessId"=i."businessId"
  GROUP BY 1,2
), active_products AS (
  SELECT id AS product_id,"businessId",name AS product_name,"stockQty"
  FROM mcp_read.products
  WHERE "isActive" AND "manageStock"
)
SELECT p."businessId",p.product_id AS id,p.product_name AS name,p."stockQty",d.units_per_day,
  p."stockQty"/nullif(d.units_per_day,0) AS days_left,
  greatest(0,ceil(14*coalesce(d.units_per_day,0))-p."stockQty") AS restock_units
FROM active_products p LEFT JOIN demand d ON d."productId"=p.product_id AND d."businessId"=p."businessId"
ORDER BY restock_units DESC,p.product_id
