-- problem link: https://leetcode.com/problems/not-boring-movies/description/?envType=problem-list-v2&envId=database

SELECT *
FROM
    cinema
WHERE
    (id % 2) = 1
    AND
    (description <> 'boring')
ORDER BY rating DESC;