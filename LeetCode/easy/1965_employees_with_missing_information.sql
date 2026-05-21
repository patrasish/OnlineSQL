-- problem link: https://leetcode.com/problems/employees-with-missing-information/?envType=problem-list-v2&envId=database

WITH employees_without_salary(employee_id) AS(
    (SELECT employee_id FROM employees)
    EXCEPT
    (SELECT employee_id FROM salaries)
), employees_without_name(employee_id) AS(
    (SELECT employee_id FROM salaries)
    EXCEPT
    (SELECT employee_id FROM employees)
), employees_without_salary_or_name(employee_id) AS(
    (SELECT * FROM employees_without_salary)
    UNION
    (SELECT * FROM employees_without_name)
)

SELECT employee_id
FROM employees_without_salary_or_name
ORDER BY employee_id;