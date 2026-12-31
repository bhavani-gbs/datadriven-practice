SELECT
  employee_id,
  emp_name,
  department,
  salary
FROM (
  SELECT
    employee_id,
    emp_name,
    department,
    salary,
    DENSE_RANK() OVER (
      ORDER BY salary DESC
    ) AS rnk
  FROM employees
) AS sal_rank
WHERE rnk = 2
