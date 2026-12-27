SELECT
  p.product_id,
  product_name,
  category
FROM products AS p
WHERE p.product_id NOT IN (
  SELECT
    t.product_id
  FROM transactions AS t
  WHERE p.product_id = t.product_id
)
