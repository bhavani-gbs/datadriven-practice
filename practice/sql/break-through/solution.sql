SELECT
  ad_campaign,
  ROUND(100.0 * COUNT_IF(clicked) / COUNT(*), 2) AS ctr_pct,
  SUM(revenue) AS total_revenue,
  COUNT(impression_id) AS impressions
FROM ad_impressions
GROUP BY ad_campaign
HAVING ctr_pct > 20.0
ORDER BY ctr_pct DESC
