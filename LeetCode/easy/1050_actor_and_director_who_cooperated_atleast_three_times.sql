-- problem link: https://leetcode.com/problems/actors-and-directors-who-cooperated-at-least-three-times/description/?envType=problem-list-v2&envId=database

SELECT
    actor_id,
    director_id
FROM
    actordirector
GROUP BY
    actor_id, director_id
HAVING
    COUNT(timestamp) >= 3;
