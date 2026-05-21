-- problem link: https://leetcode.com/problems/reformat-department-table/description/?envType=problem-list-v2&envId=database

-- Write your PostgreSQL query statement below
SELECT 
    id, 
    MAX(CASE WHEN month = 'Jan' THEN revenue ELSE null END) AS Jan_Revenue,
    MAX(CASE WHEN month = 'Feb' THEN revenue ELSE null END) AS Feb_Revenue,
    MAX(CASE WHEN month = 'Mar' THEN revenue ELSE null END) AS Mar_Revenue,
    MAX(CASE WHEN month = 'Apr' THEN revenue ELSE null END) AS Apr_Revenue,
    MAX(CASE WHEN month = 'May' THEN revenue ELSE null END) AS May_Revenue,
    MAX(CASE WHEN month = 'Jun' THEN revenue ELSE null END) AS Jun_Revenue,
    MAX(CASE WHEN month = 'Jul' THEN revenue ELSE null END) AS Jul_Revenue,
    MAX(CASE WHEN month = 'Aug' THEN revenue ELSE null END) AS Aug_Revenue,
    MAX(CASE WHEN month = 'Sep' THEN revenue ELSE null END) AS Sep_Revenue,
    MAX(CASE WHEN month = 'Oct' THEN revenue ELSE null END) AS Oct_Revenue,
    MAX(CASE WHEN month = 'Nov' THEN revenue ELSE null END) AS Nov_Revenue,
    MAX(CASE WHEN month = 'Dec' THEN revenue ELSE null END) AS Dec_Revenue
FROM Department
GROUP BY id;

-- complicated approach:=>

WITH temp(id, month)AS(
    SELECT *
    FROM (SELECT DISTINCT id FROM department)
    CROSS JOIN (VALUES('Jan'), ('Feb'), ('Mar'), ('Apr'), ('May'), ('Jun'), ('Jul'), ('Aug'), ('Sep'), ('Oct'), ('Nov'), ('Dec'))
), revised_department(id, month, revenue)AS(
    SELECT t.id, t.month, d.revenue
    FROM temp AS t
    LEFT JOIN department AS d
    ON (t.id, t.month) = (d.id, d.month)
)
SELECT
    t1.id,
    t1.revenue AS "Jan_Revenue",
    t2.revenue AS "Feb_Revenue",
    t3.revenue AS "Mar_Revenue",
    t4.revenue AS "Apr_Revenue",
    t5.revenue AS "May_Revenue",
    t6.revenue AS "Jun_Revenue",
    t7.revenue AS "Jul_Revenue",
    t8.revenue AS "Aug_Revenue",
    t9.revenue AS "Sep_Revenue",
    t10.revenue AS "Oct_Revenue",
    t11.revenue AS "Nov_Revenue",
    t12.revenue AS "Dec_Revenue"
FROM

    (SELECT id, revenue FROM revised_department WHERE month = 'Jan') AS t1
    JOIN
    (SELECT id, revenue FROM revised_department WHERE month = 'Feb') AS t2
    ON t1.id = t2.id
    JOIN
    (SELECT id, revenue FROM revised_department WHERE month = 'Mar') AS t3
    ON t1.id = t3.id
    JOIN
    (SELECT id, revenue FROM revised_department WHERE month = 'Apr') AS t4
    ON t1.id = t4.id
    JOIN
    (SELECT id, revenue FROM revised_department WHERE month = 'May') AS t5
    ON t1.id = t5.id
    JOIN
    (SELECT id, revenue FROM revised_department WHERE month = 'Jun') AS t6
    ON t1.id = t6.id
    JOIN
    (SELECT id, revenue FROM revised_department WHERE month = 'Jul') AS t7
    ON t1.id = t7.id
    JOIN
    (SELECT id, revenue FROM revised_department WHERE month = 'Aug') AS t8
    ON t1.id = t8.id
    JOIN
    (SELECT id, revenue FROM revised_department WHERE month = 'Sep') AS t9
    ON t1.id = t9.id
    JOIN
    (SELECT id, revenue FROM revised_department WHERE month = 'Oct') AS t10
    ON t1.id = t10.id
    JOIN
    (SELECT id, revenue FROM revised_department WHERE month = 'Nov') AS t11
    ON t1.id = t11.id
    JOIN
    (SELECT id, revenue FROM revised_department WHERE month = 'Dec') AS t12
    ON t1.id = t12.id
ORDER BY id;