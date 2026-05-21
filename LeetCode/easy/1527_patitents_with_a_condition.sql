-- problem link: https://leetcode.com/problems/patients-with-a-condition/?envType=problem-list-v2&envId=database

SELECT
    *
FROM
    patients
WHERE
    conditions ~ '([ ]+|^)DIAB1';