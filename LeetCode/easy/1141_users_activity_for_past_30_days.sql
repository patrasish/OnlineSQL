-- problem link: https://leetcode.com/problems/user-activity-for-the-past-30-days-i/?envType=problem-list-v2&envId=database

SELECT
    activity_date AS day,
    COUNT(DISTINCT user_id) AS active_users
FROM
    activity
WHERE
    activity_date BETWEEN ('2019-07-27'::DATE - 29) AND '2019-07-27'::DATE
GROUP BY
    activity_date;10