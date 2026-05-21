-- https://leetcode.com/problems/rearrange-products-table/?envType=problem-list-v2&envId=database

WITH products_in_store1(product_id, store, price) AS(
    SELECT
        product_id,
        'store1',
        store1
    FROM
        products
    WHERE
        store1 IS NOT NULL
), products_in_store2(product_id, store, price) AS(
    SELECT
        product_id,
        'store2',
        store2
    FROM
        products
    WHERE
        store2 IS NOT NULL
),products_in_store3(product_id, store, price) AS(
    SELECT
        product_id,
        'store3',
        store3
    FROM
        products
    WHERE
        store3 IS NOT NULL
)
SELECT *
FROM
    (SELECT * FROM products_in_store1)
    UNION
    (SELECT * FROM products_in_store2)
    UNION
    (SELECT * FROM products_in_store3);