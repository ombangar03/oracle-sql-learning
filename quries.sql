--Write an SQL query to retrieve the employee name, salary and city of all employees who earn more than 60,000.

select employee_name, salary, city
from employees
where salary > 60000
order by salary desc;


--Multiple filtering conditions
--Write an SQL query to retrieve employees who satisfy the following requirements:
--- Employee must belong to either Pune or Mumbai.
--- Salary must be greater than or equal to 65,000.
--- Display only employee_name, city and salary.
--- Sort the results by salary in ascending order.

select employee_name, city, salary
from employees 
where (city = 'Pune' OR city = 'Mumbai') and salary >= 65000
Order by salary ASC;


--NULL handling
--Write an SQL query to retrieve all employees who do not have a manager but belong to a department.
--Requirements:
--- Display employee_id, employee_name, department_id and manager_id.
--- Exclude employees who do not belong to any department.
--- Sort by employee_id in ascending order.
--Table: employees

SELECT employee_id, employee_name, department_id, manager_id
from employees 
where manager_id is null and department_id is not null
order by employee_id ASC;