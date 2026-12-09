-- Exercise 1: Inspect the employees table structure
DESC employees;

-- Exercise 2: Inspect the departments table structure
DESC departments;

--Exercise 3: Use a schema-qualified table name
select * from SQL_PRACTICE.EMPLOYEES;

-- Exercise 4: Identify the session user and current schema
SELECT
    SYS_CONTEXT('USERENV', 'SESSION_USER') AS session_user,
    SYS_CONTEXT('USERENV', 'CURRENT_SCHEMA') AS current_schema
FROM dual;