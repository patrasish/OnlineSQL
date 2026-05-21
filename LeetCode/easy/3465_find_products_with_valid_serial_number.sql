-- problem link: https://leetcode.com/problems/find-products-with-valid-serial-numbers/?envType=problem-list-v2&envId=database
SELECT *
FROM products
WHERE description ~ '\mSN\d{4}-\d{4}\M'
ORDER BY product_id;