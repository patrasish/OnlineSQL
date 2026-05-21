-- problem link: https://leetcode.com/problems/primary-department-for-each-employee?envType=problem-list-v2&envId=database

WITH employees_with_dept_cnt(employee_id, department_id, primary_flag, dept_cnt)AS(
    SELECT 
        *,
        COUNT(*) OVER(PARTITION BY employee_id)
    FROM
        employee
)
SELECT
    employee_id,
    department_id
FROM
    employees_with_dept_cnt
WHERE
    dept_cnt = 1 OR primary_flag = 'Y';