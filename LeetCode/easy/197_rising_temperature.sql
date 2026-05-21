-- problem link: https://leetcode.com/problems/rising-temperature/description/?envType=problem-list-v2&envId=database

SELECT
    l.id
FROM
    weather AS l
    JOIN
    weather AS r
    ON ((l.recorddate - r.recorddate) = 1) AND (l.temperature > r.temperature);