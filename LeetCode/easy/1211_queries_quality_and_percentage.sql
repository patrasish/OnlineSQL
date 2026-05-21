-- problem link: https://leetcode.com/problems/queries-quality-and-percentage/?envType=problem-list-v2&envId=database

SELECT
    query_name,
    ROUND(AVG(rating::NUMERIC / position), 2) AS quality,
    ROUND((SUM(CASE WHEN rating < 3 THEN 1 ELSE 0 END)::NUMERIC / COUNT(*)) *100, 2) AS poor_query_percentage
FROM
    queries
GROUP BY
    query_name;
