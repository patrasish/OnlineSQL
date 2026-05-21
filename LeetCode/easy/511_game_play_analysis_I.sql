-- problem link: https://leetcode.com/problems/game-play-analysis-i/description/?envType=problem-list-v2&envId=database

SELECT
    player_id,
    MIN(event_date) AS first_login
FROM
    activity
GROUP BY
    player_id;