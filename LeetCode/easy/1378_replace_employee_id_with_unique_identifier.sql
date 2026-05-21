-- problem link: https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/description/?envType=problem-list-v2&envId=database

SELECT
    r.unique_id, l.name
FROM
    employees AS l
    LEFT JOIN employeeUNI as r
    ON l.id = r.id;
