
-- 3. Product-level profit margins

SELECT 
    category,
    product_name,
    SUM(quantity) AS total_units,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100,
            2) AS profit_margin_pctage,
    ROUND(SUM(profit) / NULLIF(SUM(quantity), 0),
            2) AS profit_per_unit
FROM
    retail_transactions
WHERE
    quantity > 0
GROUP BY 1 , 2
HAVING SUM(sales) > 0
ORDER BY profit_margin_pctage ASC;