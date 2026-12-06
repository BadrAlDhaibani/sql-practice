-- S1: New hires of 2025.
-- Not written yet. The output contract is in docs/user-stories.md.
SELECT
  employee_id,
  first_name,
  last_name,
  hire_date,
  employment_type
FROM employees
WHERE 
  YEAR(hire_date) = 2025 
  AND employment_type IN ('FULL_TIME', 'PART_TIME')
ORDER BY
  hire_date,
  last_name,
  employee_id


