-- problem link: https://leetcode.com/problems/find-customer-referee/description/?envType=problem-list-v2&envId=database

SELECT
    name
FROM
    customer
WHERE
    referee_id IS NULL 
    OR
    referee_id <> 2;