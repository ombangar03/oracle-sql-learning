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

-- ############################################################################

-- Identify your current database user

-- select user from dual;

-- Identify your current pluggable database
-- SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS database_name
-- FROM dual;


-- Identify the tables owned by your current user
-- USER_TABLES is an Oracle data dictionary view 
-- that provides information about relational tables owned by the current user.
-- select table_name
-- from user_table;

SELECT * FROM employees;


-- SELECT table_name
-- FROM user_tables;

-- Exercise 1 — Describe the employees table
DESC employees;

-- Exercise 2 — Describe the departments table
DESC departments;

-- Exercise 3 — Retrieve data using a schema-qualified name
select * from SQL_PRACTICE.EMPLOYEES;

-- Exercise 4 — Identify the current schema
SELECT SYS_CONTEXT('USERENV', 'CURRENT_SCHEMA') AS schema_name
FROM dual;


-- Lesson 2 — Final practical exercises
-- Now that your conceptual understanding is clear, 
-- open your actual SQL_PRACTICE connection and execute these four commands individually.

