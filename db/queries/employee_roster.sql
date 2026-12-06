-- S2: Employee roster.
-- Not written yet. The output contract is in docs/user-stories.md.
SELECT
  e.employee_id,
  CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
  j.title AS job_title,
  d.department_name,
  CONCAT(m.first_name, ' ', m.last_name) AS manager_name
FROM employees AS e
JOIN job_titles AS j ON e.job_title_id = j.job_title_id
LEFT JOIN departments AS d ON e.department_id = d.department_id
LEFT JOIN employees AS m ON e.manager_id = m.employee_id
ORDER BY e.employee_id;
