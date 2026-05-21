-- problem link: https://leetcode.com/problems/triangle-judgement/?envType=problem-list-v2&envId=database

SELECT
    *,
    (
        CASE
            WHEN 2 * GREATEST(x, y, z) < (x + y + z) THEN 'Yes'
            ELSE 'No'
        END
    )AS triangle
FROM
    triangle;