-- problem link: https://leetcode.com/problems/article-views-i/?envType=problem-list-v2&envId=database

SELECT
    DISTINCT author_id AS id
FROM
    views
WHERE
    author_id = viewer_id
ORDER BY id;