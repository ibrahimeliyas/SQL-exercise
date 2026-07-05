-- string function
use parks_and_recreation;
select lower('skyfall'); 

select first_name,upper(first_name)
from employee_demographics
;
select rtrim('         sky          ');

select first_name,
substring(first_name, 1, 4),
substring(birth_date,6,2) as birth_month
from employee_demographics
;
select first_name, replace (first_name,'Tom','ibrahim')
from employee_demographics;

select locate('a', 'alexander');

select first_name, last_name,
concat(first_name,' ',last_name) as full_name
from employee_demographics;

