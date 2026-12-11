-- Exercise 1: Inspect the employees table structure
-- DESC employees;

-- Exercise 2: Inspect the departments table structure
-- DESC departments;

--Exercise 3: Use a schema-qualified table name
-- select * from SQL_PRACTICE.EMPLOYEES;

-- Exercise 4: Identify the session user and current schema
-- SELECT
    -- SYS_CONTEXT('USERENV', 'SESSION_USER') AS session_user,
    -- SYS_CONTEXT('USERENV', 'CURRENT_SCHEMA') AS current_schema
-- FROM dual;

-- ############################################################################

--Multiple NULL conditions

-- Retrieve all employees who have both a manager and an assigned department.

select * from EMPLOYEES
where manager_id is not null
and department_id is not null;

-- Combined conditions
-- Retrieve all employees who live in either Pune or Mumbai and earn more than 70,000.
select * from EMPLOYEES
where city IN ('Pune', 'Mumbai') 
and salary > 70000;

-- Operator precedence

-- Retrieve all employees who satisfy the following requirements:
-- - Belong to department 1 or earn more than 80,000.
-- - Must live in Mumbai.

select * from 
EMPLOYEES 
where DEPARTMENT_ID = 1 or salary > 80000
and city = 'Mumbai';

-- Multiple-column sorting

-- Retrieve all employees and sort them by:
-- - Department ID in ascending order.
-- - Salary in descending order within each department.
-- - Employees without a department should appear last.

select * from EMPLOYEES
where DEPARTMENT_ID is null;
