-- problem link: https://leetcode.com/problems/invalid-tweets/?envType=problem-list-v2&envId=database

SELECT
    tweet_id
FROM
    tweets
WHERE
    LENGTH(content) > 15;