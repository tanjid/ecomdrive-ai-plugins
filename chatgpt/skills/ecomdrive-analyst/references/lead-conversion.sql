WITH workload AS (
  SELECT "businessId","webOrderId",count(*) AS assignments
  FROM mcp_read.lead_assignments GROUP BY 1,2
)
SELECT w."businessId",w."orderSource",count(*) AS leads,
  count(*) FILTER (WHERE w.status='COMPLETE') AS converted,
  avg((w.status='COMPLETE')::int) AS conversion,
  count(*) FILTER (WHERE a.assignments>1) AS reassigned_leads
FROM mcp_read.web_orders w
LEFT JOIN workload a ON a."businessId"=w."businessId" AND a."webOrderId"=w.id
WHERE w."businessDate" >= DATE '2026-12-01' AND w."businessDate" < DATE '2027-01-01'
GROUP BY 1,2
