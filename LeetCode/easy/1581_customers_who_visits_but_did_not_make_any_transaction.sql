-- problem link: https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/?envType=problem-list-v2&envId=database

SELECT
    customer_id,
    COUNT(1) AS count_no_trans
FROM
    (
        SELECT 
            customer_id
        FROM visits AS v
            LEFT JOIN transactions AS t
            ON v.visit_id = t.visit_id
        WHERE
            t.visit_id IS NULL
    )
GROUP BY
    customer_id;