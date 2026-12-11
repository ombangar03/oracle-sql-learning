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

-- Retrieve employees who live in Pune and earn more than 60,000
select EMPLOYEE_NAME, city, salary
from 
EMPLOYEES 
where city = 'Pune' and salary > 60000;

-- Retrieve employees who do not live in Pune or Mumbai.
select EMPLOYEE_NAME, CITY 
from EMPLOYEES
where city NOT IN ('Pune', 'Mumbai');
SELECT employee_name, city
FROM employees
WHERE city <> 'Pune'
  AND city <> 'Mumbai';
-- city != 'Pune' 
--         and city != 'Mumbai';

-- Retrieve employees whose salary is outside the inclusive range of 50,000 to 80,000.
SELECT employee_name, salary 
from EMPLOYEES 
where salary not between 50000 and 80000;

--Retrieve employees whose names end with the letter 'a'.
select * from EMPLOYEES
where employee_name like '%a';

-- Retrieve employees whose names contain the letter 'a' anywhere.
select * from EMPLOYEES
where employee_name LIKE '%a%';

-- Pattern	Meaning
-- 'a%'	Starts with a
-- '%a'	Ends with a
-- '%a%'	Contains a
-- '_a%'	Second character is a
-- 'a_'	Exactly two characters, starting with a
-- '____'	Exactly four characters
-- 'a%a'	Starts and ends with a


