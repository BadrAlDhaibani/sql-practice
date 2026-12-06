-- Headcount at Q1 close: everyone employed on 2026-03-31.
SELECT
  e.employee_id,
  e.first_name,
  e.last_name,
  e.hire_date
FROM employees AS e
WHERE e.hire_date <= '2026-03-31' AND
  (e.termination_date IS NULL OR e.termination_date > '2026-03-31')
ORDER BY
  e.employee_id;
