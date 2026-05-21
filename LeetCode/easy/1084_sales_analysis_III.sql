-- problem link: https://leetcode.com/problems/sales-analysis-iii/description/?envType=problem-list-v2&envId=database

SELECT
    l.product_id, l.product_name
FROM
    product AS l
    JOIN
    (
        (SELECT product_id FROM sales WHERE sale_date BETWEEN '2019-01-01'::DATE AND '2019-03-31'::DATE)
        EXCEPT
        (SELECT product_id FROM sales WHERE sale_date NOT BETWEEN '2019-01-01'::DATE AND '2019-03-31'::DATE)
    ) AS r
    ON l.product_id = r.product_id;
