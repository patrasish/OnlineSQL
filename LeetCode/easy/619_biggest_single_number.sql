-- problem link: https://leetcode.com/problems/biggest-single-number/description/?envType=problem-list-v2&envId=database

SELECT MAX(num) AS num
FROM
    (
        SELECT num
        FROM mynumbers
        GROUP BY num
        HAVING count(1) = 1
    ) AS temp;