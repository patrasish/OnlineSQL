-- problem link: https://leetcode.com/problems/number-of-unique-subjects-taught-by-each-teacher/description/?envType=problem-list-v2&envId=database

SELECT
    teacher_id, COUNT(DISTINCT subject_id) AS cnt
FROM 
    teacher
GROUP BY 
    teacher_id;
