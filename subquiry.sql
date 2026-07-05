-- sub queries
select *
from employee_demographics
where employee_id in (
  select employee_id
  from employee_salary
  where dept_id = 1)
  
;

SELECT
    e1.employee_id,
    e1.salary
FROM employee_salary as e1
WHERE salary > (
    SELECT AVG(salary)
    FROM employee_salary as e2
    WHERE e1.dept_id = e2.dept_id
);

SELECT *
FROM employee_demographics
WHERE employee_id IN (
    SELECT employee_id
    FROM employee_salary
    WHERE salary > 60000
);
SELECT *
FROM employee_salary
WHERE salary = (
    SELECT MAX(salary)
    FROM employee_salary
);