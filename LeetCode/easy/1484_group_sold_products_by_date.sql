-- problem link: https://leetcode.com/problems/group-sold-products-by-the-date/description/?envType=problem-list-v2&envId=database

SELECT 
    sell_date,
    count(*) AS num_sold,
    string_agg(product, ',' ORDER BY product) AS products
FROM
    (SELECT DISTINCT * FROM activities)
GROUP BY
    sell_date
ORDER BY
    sell_date;