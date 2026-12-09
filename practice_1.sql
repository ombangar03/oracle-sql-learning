-- Retrieve all employee records.
select * from EMPLOYEES;

-- Retrieve only the employee name, salary and city of all employees.
select employee_name,
        salary,
        city
from EMPLOYEES;

-- Retrieve employees whose salary is greater than 60,000.
select * from EMPLOYEES
where SALARY > 60000;

-- Retrieve all employees who live in Pune or Mumbai.
select * from EMPLOYEES
where city IN ('Pune', 'Mumbai');


--Retrieve employees whose salary is between 50,000 and 80,000, inclusive.
select * from EMPLOYEES
where salary between 50000 and 80000;


-- Retrieve all unique cities from the employees table.
select distinct city
from EMPLOYEES;

-- Retrieve employees whose names start with the letter 'P'.
select * from EMPLOYEES
where EMPLOYEE_NAME LIKE 'P%' ;

-- Retrieve employees who do not have a manager.
select * from EMPLOYEES
where MANAGER_ID is null;

-- Retrieve employees from department 1 and sort their salaries in descending order.
select DEPARTMENT_ID, SALARY
from 
EMPLOYEES
where DEPARTMENT_ID = 1
order by SALARY DESC;

-- Retrieve the three highest-paid employees using Oracle SQL syntax.
select *
from EMPLOYEES
order by SALARY desc
fetch first 3 rows only;