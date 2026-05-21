-- problem link: https://leetcode.com/problems/the-latest-login-in-2020/?envType=problem-list-v2&envId=database

SELECT
    user_id,
    MAX(time_stamp) AS last_stamp
FROM
    logins
WHERE
    EXTRACT(YEAR FROM time_stamp) = 2020
GROUP BY
    user_id;