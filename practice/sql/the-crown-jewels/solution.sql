WITH tot AS (
  SELECT
    product_id,
    round(SUM(total_amount),3) AS total_revenue
  FROM transactions
  WHERE product_id IS NOT NULL
  GROUP BY product_id
  ORDER BY total_revenue DESC
)

SELECT
  p.product_name,
  t.total_revenue
FROM tot AS t
JOIN products AS p
  ON t.product_id = p.product_id
ORDER BY t.total_revenue DESC
limit 5
