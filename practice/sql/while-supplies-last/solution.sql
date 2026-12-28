SELECT
  p.category,
  COUNT(DISTINCT (t.product_id)) AS product_sold,
  SUM(t.total_amount) AS total_revenue
FROM products AS p
JOIN transactions AS t
  ON p.product_id = t.product_id
WHERE in_stock = 1
GROUP BY category
ORDER BY total_revenue DESC
