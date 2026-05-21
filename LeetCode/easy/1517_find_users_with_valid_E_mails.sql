-- problem link: https://leetcode.com/problems/find-users-with-valid-e-mails/description/?envType=problem-list-v2&envId=database

SELECT * 
FROM
    users
WHERE
    mail ~ '^[a-zA-Z][a-zA-Z0-9_.-]*@leetcode\.com$';