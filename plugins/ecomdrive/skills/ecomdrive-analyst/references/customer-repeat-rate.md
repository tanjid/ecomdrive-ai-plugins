# Customer repeat rate

Calculate lifetime repeat rate among customers with delivered orders, separately per business.

Check the connected catalog for these views and columns before using this example.

## SQL query

SELECT "businessId",count(*) AS buyers,count(*) FILTER (WHERE "deliveredOrderCount">1) AS repeat_buyers,
  avg(("deliveredOrderCount">1)::int) AS repeat_rate
FROM mcp_read.customer_orders_rollup WHERE "deliveredOrderCount">0 GROUP BY 1
