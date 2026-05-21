-- problem link: https://leetcode.com/problems/delete-duplicate-emails/description/?envType=problem-list-v2&envId=database

DELETE
FROM
    person AS l
USING
    person AS r
WHERE
    l.email = r.email AND l.id > r.id;