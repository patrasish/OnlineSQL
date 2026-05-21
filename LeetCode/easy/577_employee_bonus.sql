-- problem link: https://leetcode.com/problems/employee-bonus/description/?envType=problem-list-v2&envId=database

SELECT
    name,
    bonus
FROM
    employee AS e
    LEFT JOIN
    bonus AS b
    ON e.empId = b.empId
WHERE
    b.bonus IS NULL
    OR
    b.bonus < 1000;