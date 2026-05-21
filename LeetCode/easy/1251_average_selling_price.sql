-- problem link: https://leetcode.com/problems/average-selling-price/description/?envType=problem-list-v2&envId=database

WITH sell_summary(product_id, total_units, total_amount)AS(
    SELECT l.product_id, SUM(r.units), SUM(r.units * l.price)
    FROM
        prices AS l
        LEFT JOIN unitssold AS r
        ON
        (l.product_id = r.product_id)
        AND
        (r.purchase_date BETWEEN l.start_date AND l.end_date)
    GROUP BY
        l.product_id
)
SELECT
    product_id, COALESCE(ROUND(total_amount::NUMERIC / total_units, 2), 0) AS average_price
FROM
    sell_summary;