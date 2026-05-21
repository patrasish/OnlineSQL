-- problem link: https://leetcode.com/problems/big-countries/?envType=problem-list-v2&envId=database

SELECT
    name,
    population,
    area
FROM
    world
WHERE
    area >= 3000000
    OR
    population >= 25000000;