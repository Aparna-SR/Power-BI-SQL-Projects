------ Monthly revenue & profit trend

SELECT
    DATE_FORMAT(order_date_clean, '%Y-%m') AS year_month_data,
    SUM(quantity) AS total_units,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(shipping_cost), 2) AS total_shipping_cost,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2) AS profit_margin_pctage
FROM retail_transactions
WHERE quantity > 0
  AND order_date_clean IS NOT NULL
GROUP BY 1
ORDER BY 1;
