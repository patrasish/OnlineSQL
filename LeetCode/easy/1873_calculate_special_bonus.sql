-- problem link: https://leetcode.com/problems/calculate-special-bonus/description/?envType=problem-list-v2&envId=database

SELECT
    employee_id,
    (
        CASE
            WHEN (employee_id % 2) = 1 AND (name !~ '^M') THEN salary
            ELSE 0

        END
    )AS bonus
FROM
    employees
ORDER BY
    employee_id;