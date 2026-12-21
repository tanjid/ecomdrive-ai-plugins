# Cash COD

Report current account balances and unsettled delivered or partial COD separately, across all dates.

Check the connected catalog for these views and columns before using this example.

```sql
WITH cash AS (
  SELECT "businessId",sum(balance) AS balance_bdt FROM mcp_read.accounts WHERE "isActive" GROUP BY 1
), cod AS (
  SELECT o."businessId",sum(o."grandTotal") FILTER (WHERE NOT f."courierPaid") AS unpaid_cod_bdt,
    count(*) FILTER (WHERE f."id" IS NULL) AS missing_financials
  FROM mcp_read.orders o LEFT JOIN mcp_read.order_financials f ON f."orderId"=o."id" AND f."businessId"=o."businessId"
  WHERE o."currentStatus" IN ('Delivered','Partial') GROUP BY 1
)
SELECT b."businessId",b."businessName",c."balance_bdt",d."unpaid_cod_bdt",d."missing_financials"
FROM mcp_read.businesses b LEFT JOIN cash c ON c."businessId"=b."businessId" LEFT JOIN cod d ON d."businessId"=b."businessId"
```
