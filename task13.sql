/*
Write a query that returns all employees (emp_id) including their position_title, 
department, their salary, and the rank of that salary partitioned by department.

The highest salary per division should have rank 1.
*/
SELECT
emp_id,
position_title,
department,
salary,
DENSE_RANK() OVER(PARTITION BY department ORDER BY salary DESC) AS rank
FROM employees e LEFT JOIN departments d ON e.department_id = d.department_id

