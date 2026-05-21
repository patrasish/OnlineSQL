-- https://leetcode.com/problems/the-number-of-employees-which-report-to-each-employee/description/?envType=problem-list-v2&envId=database

WITH managers(manager_id, name, employee_id)AS(
    SELECT m.employee_id, m.name, e.employee_id, e.age
    FROM employees AS m
        JOIN employees AS e
        ON m.employee_id = e.reports_to
)
SELECT 
    manager_id AS employee_id,
    name,
    COUNT(employee_id) AS reports_count,
    CAST(AVG(age) AS INTEGER) AS average_age
FROM
    managers
GROUP BY
    manager_id, name
ORDER BY
    employee_id;