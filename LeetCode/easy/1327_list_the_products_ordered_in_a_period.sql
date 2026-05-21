-- problem link: https://leetcode.com/problems/list-the-products-ordered-in-a-period/description/?envType=problem-list-v2&envId=database

WITH product_summary(product_id, unit)AS(
    SELECT
        product_id, SUM(unit)
    FROM
        orders
    WHERE
        EXTRACT(MONTH FROM order_date) = 2
        AND
        EXTRACT(YEAR FROM order_date) = 2020
    GROUP BY
        product_id
    HAVING
        SUM(unit) >= 100
)
SELECT
    product_name, unit
FROM
    product_summary
    JOIN products
    ON product_summary.product_id = products.product_id;