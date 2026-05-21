-- problem link: https://leetcode.com/problems/customer-placing-the-largest-number-of-orders/description/?envType=problem-list-v2&envId=database

WITH order_summary AS(
    SELECT
        customer_number,
        COUNT(*) AS orders_cnt
    FROM
        orders
    GROUP BY
        customer_number
)
SELECT
    customer_number
FROM
    order_summary
WHERE
    orders_cnt = (SELECT MAX(orders_cnt) FROM order_summary);