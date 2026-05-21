-- problem link: https://leetcode.com/problems/sales-person/description/?envType=problem-list-v2&envId=database


SELECT
    DISTINCT(s.name)
FROM
    salesperson AS s
WHERE
    s.name NOT IN(
        SELECT ss.name
        FROM
            salesperson AS ss
            JOIN orders AS o
            ON ss.sales_id = o.sales_id
            JOIN company AS c
            ON o.com_id = c.com_id
        WHERE
            c.name = 'RED'
    );