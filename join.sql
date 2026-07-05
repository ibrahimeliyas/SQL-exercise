-- joining multiplr tables together
use parks_and_recreation;
select *
from employee_demographics as dem
inner join employee_salary as sal
   on dem.employee_id = sal.employee_id
inner join parks_departments pd
  on sal.dept_id = pd.department_id
;
select *
from parks_departments;