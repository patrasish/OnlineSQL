-- problem link: https://leetcode.com/problems/product-sales-analysis-i/description/?envType=problem-list-v2&envId=database

SELECT p.product_name, s.year, s.price
FROM
    sales AS s
    JOIN product AS p
    ON s.product_id = p.product_id;

