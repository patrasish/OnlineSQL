-- problem link: https://leetcode.com/problems/classes-with-at-least-5-students/description/?envType=problem-list-v2&envId=database

SELECT
    class
FROM
    courses
GROUP BY
    class
HAVING
    COUNT(*) >= 5;