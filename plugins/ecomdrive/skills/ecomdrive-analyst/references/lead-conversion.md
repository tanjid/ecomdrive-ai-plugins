# Lead conversion

Compare COMPLETE conversion by lead source and show how many leads were reassigned.

Check the connected catalog for these views and columns before using this example. Replace the example dates with the requested Dhaka dates, including the start and excluding the end.

## SQL query

WITH workload AS (
  SELECT "businessId","webOrderId",count(*) AS assignments
  FROM mcp_read.lead_assignments GROUP BY 1,2
), scoped_leads AS (
  SELECT id AS web_order_id,"businessId","orderSource",status
  FROM mcp_read.web_orders
  WHERE "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
)
SELECT w."businessId",w."orderSource",count(*) AS leads,
  count(*) FILTER (WHERE w.status='COMPLETE') AS converted,
  avg((w.status='COMPLETE')::int) AS conversion,
  count(*) FILTER (WHERE a.assignments>1) AS reassigned_leads
FROM scoped_leads w
LEFT JOIN workload a ON a."businessId"=w."businessId" AND a."webOrderId"=w.web_order_id
GROUP BY 1,2
