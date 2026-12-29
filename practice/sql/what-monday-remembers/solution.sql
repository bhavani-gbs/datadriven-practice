WITH weekday_daily_sales AS (
  SELECT
    product_category,
    sale_date,
    SUM(revenue) AS daily_revenue
  FROM store_sales_raw
  WHERE EXTRACT(DOW FROM sale_date) NOT IN (0, 6)
  GROUP BY product_category, sale_date
)

SELECT
  product_category,
  sale_date,
  ROUND(
    AVG(daily_revenue) OVER (
      PARTITION BY product_category
      ORDER BY sale_date
      RANGE BETWEEN INTERVAL '6 days' PRECEDING AND CURRENT ROW
    ),
    3
  ) AS rolling_avg_revenue
FROM weekday_daily_sales
ORDER BY product_category, sale_date
