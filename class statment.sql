-- case statment

select first_name,
last_name,
case 
  when age<=30 then ' young'
  when age between 31 and 50 then 'old'
  when age >=50 then 'on the way'
end as age_bracket
from employee_demographics;

-- pay increase
-- <50000 = 5%
-- >50000 = 7%
-- fiance bonus= 10% bonus
select first_name,last_name,salary,
case
 when salary < 50000 then (salary*0.05) + salary
 when salary >= 50000  then salary +( salary *0.07)
end as new_salary,
case 
 when dept_id  = 6 then salary*0.10
end as bonus
from employee_salary;

select*
from employee_salary;