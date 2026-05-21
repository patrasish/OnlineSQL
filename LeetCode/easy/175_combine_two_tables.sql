-- problem link: https://leetcode.com/problems/combine-two-tables/?envType=problem-list-v2&envId=database

SELECT
    p.firstname, p.lastName, a.city, a.state
FROM
    person AS p
    LEFT JOIN address AS a
    ON p.personId = a.personId;