WITH sal_rnk AS (
  SELECT
    employee_id,
    emp_name,
    department,
    salary,
    DENSE_RANK() OVER (
      ORDER BY salary DESC
    ) AS rnk
  FROM employees
)

SELECT
  *
FROM sal_rnk
WHERE rnk = 3
