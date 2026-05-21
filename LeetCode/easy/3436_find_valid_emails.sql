-- problem link: https://leetcode.com/problems/find-valid-emails/?envType=problem-list-v2&envId=database

SELECT *
FROM Users
WHERE
    email ~ '^[a-zA-Z0-9_]+@[a-zA-Z]+\.com$'
ORDER BY user_id;

