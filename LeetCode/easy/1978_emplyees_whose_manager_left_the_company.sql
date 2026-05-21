-- problem link: https://leetcode.com/problems/employees-whose-manager-left-the-company/description/?envType=problem-list-v2&envId=database

SELECT E.employee_id AS employee_id
FROM
    Employees AS E
    LEFT JOIN Employees AS L
    ON E.manager_id = L.employee_id
WHERE
    L.employee_id IS NULL AND E.manager_id IS NOT NULL AND E.salary < 30000
ORDER BY
    E.employee_id;