SELECT
  svc_name,
  ROUND(
    100 * COUNT_IF(LOWER(status) IN ('failed', 'rolled_back')) * 1.0 / COUNT_IF(status <> 'in_progress'),
    2
  ) AS failure_pct,
  ROUND(
    100.0 * SUM(
      CASE
        WHEN LOWER(status) IN ('failed', 'rolled_back') THEN dur_secs
        ELSE 0
      END
    ) / SUM(dur_secs),
    2
  ) AS failure_time_pct
FROM deploy_logs
GROUP BY svc_name
