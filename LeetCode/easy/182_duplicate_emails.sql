-- problem link: https://leetcode.com/problems/duplicate-emails/description/?envType=problem-list-v2&envId=database

SELECT
    email AS "Email"
FROM
    person
GROUP BY
    email
HAVING
    COUNT(*) > 1;