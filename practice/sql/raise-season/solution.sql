SELECT
  department,
  employee_id,
  emp_name,
  salary
FROM (
  SELECT
    employee_id,
    emp_name,
    department,
    salary,
    DENSE_RANK() OVER (
      PARTITION BY department
      ORDER BY salary DESC, employee_id DESC
    ) AS rnk
  FROM employees
) AS re
WHERE rnk <= 10
