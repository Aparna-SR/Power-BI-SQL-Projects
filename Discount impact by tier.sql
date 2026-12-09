-- 2. Discount impact by tier

SELECT 
    CASE
        WHEN COALESCE(discount, 0) = 0 THEN '0% (No Discount)'
        WHEN COALESCE(discount, 0) <= 0.10 THEN '1% - 10%'
        WHEN COALESCE(discount, 0) <= 0.20 THEN '11% - 20%'
        ELSE 'Over 20%'
    END AS discount_tier,
    SUM(quantity) AS total_units,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(shipping_cost), 2) AS total_shipping_cost,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100,
            2) AS profit_margin_pctage
FROM
    retail_transactions
WHERE
    quantity > 0
GROUP BY 1
ORDER BY total_sales DESC;
