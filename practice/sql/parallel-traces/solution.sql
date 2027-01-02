SELECT DISTINCT
  e1.user_id,
  e2.user_id
FROM experiments AS e1
JOIN experiments AS e2
  ON e1.exp_name = e2.exp_name
WHERE e1.user_id < e2.user_id
  AND e1.platform = e2.platform
and e1.variant !=e2.variant
ORDER BY e1.user_id
