-- problem link: https://leetcode.com/problems/employees-earning-more-than-their-managers/?envType=problem-list-v2&envId=database

SELECT
    e.name AS "Employee"
FROM
    employee AS e
    JOIN
    employee AS m
    ON e.managerId = m.id AND e.salary > m.salary;