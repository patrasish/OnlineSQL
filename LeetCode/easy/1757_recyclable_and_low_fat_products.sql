-- problem link: https://leetcode.com/problems/recyclable-and-low-fat-products/?envType=problem-list-v2&envId=database

SELECT 
    product_id
FROM
    products
WHERE
    low_fats = 'Y'
    AND
    recyclable = 'Y';
