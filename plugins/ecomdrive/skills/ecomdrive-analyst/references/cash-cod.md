# Cash COD

Report current account balances and unsettled delivered or partial COD separately, across all dates.

Check the connected catalog for these views and columns before using this example.

## SQL query

WITH cash AS (
  SELECT "businessId",sum(balance) AS balance_bdt FROM mcp_read.accounts WHERE "isActive" GROUP BY 1
), delivered_orders AS (
  SELECT id AS order_id,"businessId","grandTotal"
  FROM mcp_read.orders
  WHERE "currentStatus" IN ('Delivered','Partial')
), financials AS (
  SELECT id AS financial_id,"businessId","orderId","courierPaid"
  FROM mcp_read.order_financials
), cod AS (
  SELECT o."businessId",sum(o."grandTotal") FILTER (WHERE NOT f."courierPaid") AS unpaid_cod_bdt,
  count(*) FILTER (WHERE f.financial_id IS NULL) AS missing_financials
  FROM delivered_orders o LEFT JOIN financials f ON f."orderId"=o.order_id AND f."businessId"=o."businessId"
  GROUP BY 1
)
SELECT b."businessId",b."businessName",c.balance_bdt,d.unpaid_cod_bdt,d.missing_financials
FROM mcp_read.businesses b LEFT JOIN cash c ON c."businessId"=b."businessId" LEFT JOIN cod d ON d."businessId"=b."businessId"
