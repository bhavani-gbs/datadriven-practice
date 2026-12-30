WITH healthy_runs AS (
  SELECT DISTINCT
    task_name,
    logical_date
  FROM pipeline_runs
  WHERE run_state IN ('success', 'skipped')
),
lagged_runs AS (
  SELECT
    task_name,
    logical_date,
    LAG(logical_date) OVER (
      PARTITION BY task_name
      ORDER BY logical_date
    ) AS prev_logical_date
  FROM healthy_runs
)
SELECT
  task_name,
  logical_date
FROM lagged_runs
WHERE DATEDIFF(logical_date, prev_logical_date) > 1
ORDER BY task_name, logical_date;
