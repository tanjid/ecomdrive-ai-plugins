SELECT "businessId",count(*) AS buyers,count(*) FILTER (WHERE "deliveredOrderCount">1) AS repeat_buyers,
  avg(("deliveredOrderCount">1)::int) AS repeat_rate
FROM mcp_read.customer_orders_rollup WHERE "deliveredOrderCount">0 GROUP BY 1
