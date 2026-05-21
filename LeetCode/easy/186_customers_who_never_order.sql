-- problem link: https://leetcode.com/problems/customers-who-never-order/?envType=problem-list-v2&envId=database

SELECT
    name AS "Customers"
FROM
    customers AS l
    LEFT JOIN orders AS r
    ON l.id = r.customerId
WHERE
    r.customerId IS NULL;