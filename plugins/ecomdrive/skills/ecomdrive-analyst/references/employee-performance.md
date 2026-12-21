# Employee workload

Show unranked workload records with counts of leads, conversions, orders, calls, cancellations and returns, plus response and talk times. Keep unassigned work separate. Report conversion rates at business level. Do not score, compare or rank named employees.

Check the connected catalog for these views and columns before using this example. Replace the example dates with the requested Dhaka dates, including the start and excluding the end.

```sql
WITH orders_by_person AS (
  SELECT "businessId","orderTakerId" AS employee, count(*) AS taken,
    count(*) FILTER (WHERE "currentStatus"='Delivered') AS delivered,
    count(*) FILTER (WHERE "currentStatus" IN ('Cancelled','Pending_Cancel')) AS cancelled,
    count(*) FILTER (WHERE "currentStatus" IN ('Returned','Pending_Return')) AS returned
  FROM mcp_read.orders WHERE "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
  GROUP BY 1,2
), leads AS (
  SELECT "businessId","assignedToId" AS employee, count(*) AS leads,
    count(*) FILTER (WHERE status='COMPLETE') AS converted,
    avg(extract(epoch FROM "firstActionAt"-"assignedAt")) FILTER
      (WHERE "firstActionAt">="assignedAt" AND "firstActionById"="assignedToId") AS response_seconds
  FROM mcp_read.web_orders WHERE "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
  GROUP BY 1,2
), phones AS (
  SELECT "businessId","employeeId" AS employee,count(*) AS calls_made,
    count("answeredAt") AS answered,sum("talkSeconds") AS talk_seconds
  FROM mcp_read.calls WHERE "businessDate" >= DATE '2026-12-01' AND "businessDate" < DATE '2027-01-01'
    AND lower(direction)='outbound' AND NOT "isAutoCall"
  GROUP BY 1,2
), people AS (
  SELECT "businessId","employeeId" AS employee FROM mcp_read.employees
  UNION SELECT "businessId",employee FROM orders_by_person
  UNION SELECT "businessId",employee FROM leads
  UNION SELECT "businessId",employee FROM phones
)
SELECT k."businessId",k."employee" AS "employeeId",
  CASE WHEN k."employee" IS NULL THEN 'Unassigned' ELSE coalesce(e."displayName",'Unknown employee') END AS "displayName",
  coalesce(l."leads",0) AS leads,
  coalesce(l."converted",0) AS converted,
  sum(coalesce(l."converted",0)) OVER (PARTITION BY k."businessId")::numeric /
    nullif(sum(coalesce(l."leads",0)) OVER (PARTITION BY k."businessId"),0) AS business_conversion,
  l."response_seconds",coalesce(p."calls_made",0) AS calls_made,p."answered",p."talk_seconds",
  coalesce(o."taken",0) AS orders_taken,o."delivered",o."cancelled",o."returned"
FROM people k
LEFT JOIN mcp_read.employees e ON e."businessId"=k."businessId" AND e."employeeId"=k."employee"
LEFT JOIN orders_by_person o ON o."businessId"=k."businessId" AND coalesce(o."employee",'')=coalesce(k."employee",'')
LEFT JOIN leads l ON l."businessId"=k."businessId" AND coalesce(l."employee",'')=coalesce(k."employee",'')
LEFT JOIN phones p ON p."businessId"=k."businessId" AND coalesce(p."employee",'')=coalesce(k."employee",'')
```
