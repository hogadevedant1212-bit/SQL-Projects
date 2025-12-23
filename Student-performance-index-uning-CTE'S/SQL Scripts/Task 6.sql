WITH RECURSIVE cte_h AS
(
SELECT
	emp_id,
    first_name,
    manager_id,
    1 AS level
FROM employee_hierarchy
WHERE manager_id IS NULL
UNION ALL
SELECT
	eh.emp_id,
    eh.first_name,
    eh.manager_id,
    ch.level+1 AS level
FROM employee_hierarchy eh
JOIN cte_h ch
ON ch.emp_id=eh.manager_id
)
SELECT*
FROM cte_h

