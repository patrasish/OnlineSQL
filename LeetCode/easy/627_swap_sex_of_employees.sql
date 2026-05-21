-- problem link: https://leetcode.com/problems/swap-sex-of-employees/description/?envType=problem-list-v2&envId=database

UPDATE salary
SET
    sex = CASE
            WHEN sex = 'm' THEN 'f'
            ELSE 'm'
          END;