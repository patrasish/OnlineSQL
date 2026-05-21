-- problem link: https://leetcode.com/problems/students-and-examinations/?envType=problem-list-v2&envId=database

WITH student_with_subject(student_id, student_name, subject_name)AS(
    SELECT
        *
    FROM 
        students
        CROSS JOIN subjects
)
SELECT l.student_id, l.student_name, l.subject_name, COUNT(r.student_id) AS attended_exams
FROM
    student_with_subject AS l
    LEFT JOIN examinations AS r
    ON (l.student_id, l.subject_name) = (r.student_id, r.subject_name)
GROUP BY
    l.student_id, l.student_name, l.subject_name
ORDER BY l.student_id, l.student_name;
