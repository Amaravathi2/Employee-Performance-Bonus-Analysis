--CREATE DATABASE employee;

use employee

 
-- TASK 3: Fetch EMP_ID, FIRST_NAME, LAST_NAME, GENDER, and DEPT
--         from emp_record_table — list all employees with department.
SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    GENDER,
    DEPT
FROM emp_record_table
ORDER BY DEPT, EMP_ID;
 -- TASK 4: Fetch EMP_ID, FIRST_NAME, LAST_NAME, GENDER, DEPT, EMP_RATING
--         filtered by EMP_RATING (three separate queries)
SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    GENDER,
    DEPT,
    EMP_RATING
FROM emp_record_table
WHERE EMP_RATING < 2;
SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    GENDER,
    DEPT,
    EMP_RATING
FROM emp_record_table
WHERE EMP_RATING > 4;

SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    GENDER,
    DEPT,
    EMP_RATING
FROM emp_record_table
WHERE EMP_RATING BETWEEN 2 AND 4;

-- TASK 5: Concatenate FIRST_NAME and LAST_NAME of employees in the
--         Finance department and alias the result as NAME.

SELECT
    CONCAT(FIRST_NAME, ' ', LAST_NAME) AS NAME,
    DEPT
FROM emp_record_table
WHERE DEPT = 'FINANCE';

-- TASK 6: List employees who have someone reporting to them.
--         Show the number of reporters (including the President).

SELECT
    m.EMP_ID,
    CONCAT(m.FIRST_NAME, ' ', m.LAST_NAME) AS MANAGER_NAME,
    m.ROLE,
    m.DEPT,
    COUNT(e.EMP_ID)                        AS NO_OF_REPORTERS
FROM emp_record_table m
JOIN emp_record_table e ON e.MANAGER_ID = m.EMP_ID
GROUP BY m.EMP_ID, m.FIRST_NAME, m.LAST_NAME, m.ROLE, m.DEPT
ORDER BY NO_OF_REPORTERS DESC;

-- TASK 7: List all employees from the Healthcare and Finance
--         departments using UNION.

SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, ROLE, DEPT, EMP_RATING
FROM emp_record_table
WHERE DEPT = 'HEALTHCARE'
 
UNION
 
SELECT EMP_ID, FIRST_NAME, LAST_NAME, GENDER, ROLE, DEPT, EMP_RATING
FROM emp_record_table
WHERE DEPT = 'FINANCE'
 
ORDER BY DEPT, EMP_ID;

-- TASK 8: List EMP_ID, FIRST_NAME, LAST_NAME, ROLE, DEPT, EMP_RATING
--         grouped by DEPT, including the max EMP_RATING per department.

SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    ROLE,
    DEPT,
    EMP_RATING,
    MAX(EMP_RATING) OVER (PARTITION BY DEPT) AS MAX_DEPT_RATING
FROM emp_record_table
ORDER BY DEPT, EMP_RATING DESC;

-- TASK 9: Calculate the minimum and maximum salary of employees
--         in each role.

SELECT
    ROLE,
    MIN(SALARY) AS MIN_SALARY,
    MAX(SALARY) AS MAX_SALARY
FROM emp_record_table
GROUP BY ROLE
ORDER BY MAX_SALARY DESC;

-- TASK 10: Assign ranks to each employee based on their experience
--          using the RANK() window function.

SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    ROLE,
    DEPT,
    EXP,
    RANK() OVER (ORDER BY EXP DESC) AS EXP_RANK
FROM emp_record_table
ORDER BY EXP_RANK;

-- TASK 11: Create a VIEW that displays employees in various countries
--          whose salary is more than 6000.

 
-- SQL Server syntax: use IF EXISTS drop, then CREATE VIEW
IF OBJECT_ID('employee_salary_above_6000', 'V') IS NOT NULL
    DROP VIEW employee_salary_above_6000;
GO
 
CREATE VIEW employee_salary_above_6000 AS
SELECT
    EMP_ID,
    CONCAT(FIRST_NAME, ' ', LAST_NAME) AS EMP_NAME,
    COUNTRY,
    CONTINENT,
    SALARY,
    ROLE,
    DEPT
FROM emp_record_table
WHERE SALARY > 6000;
GO
 
-- Query the view
SELECT * FROM employee_salary_above_6000
ORDER BY SALARY DESC;

-- TASK 12: Nested query to find employees with experience
--          greater than 10 years

SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    ROLE,
    DEPT,
    EXP,
    SALARY
FROM emp_record_table
WHERE EMP_ID IN (
    SELECT EMP_ID
    FROM emp_record_table
    WHERE EXP > 10
)
ORDER BY EXP DESC;

-- TASK 13: Stored procedure to retrieve details of employees
--          with experience greater than 3 years.

IF OBJECT_ID('GetEmployeesWithExperience', 'P') IS NOT NULL
    DROP PROCEDURE GetEmployeesWithExperience;
GO
 
CREATE PROCEDURE GetEmployeesWithExperience
AS
BEGIN
    SELECT
        EMP_ID,
        FIRST_NAME,
        LAST_NAME,
        GENDER,
        ROLE,
        DEPT,
        EXP,
        COUNTRY,
        SALARY,
        EMP_RATING
    FROM emp_record_table
    WHERE EXP > 3
    ORDER BY EXP DESC;
END;
GO
 
-- Execute the stored procedure
EXEC GetEmployeesWithExperience;

--TASK 14: Stored function using the project table to check whether
--          the job profile assigned to each employee in the
--          data_science_team matches the organisation's standard.
IF OBJECT_ID('CheckJobProfile', 'FN') IS NOT NULL
    DROP FUNCTION CheckJobProfile;
GO
 
CREATE FUNCTION CheckJobProfile(@emp_exp INT)
RETURNS VARCHAR(50)
AS
BEGIN
    DECLARE @expected_role VARCHAR(50);
 
    IF @emp_exp <= 2
        SET @expected_role = 'JUNIOR DATA SCIENTIST';
    ELSE IF @emp_exp <= 5
        SET @expected_role = 'ASSOCIATE DATA SCIENTIST';
    ELSE IF @emp_exp <= 10
        SET @expected_role = 'SENIOR DATA SCIENTIST';
    ELSE IF @emp_exp <= 12
        SET @expected_role = 'LEAD DATA SCIENTIST';
    ELSE
        SET @expected_role = 'MANAGER';
 
    RETURN @expected_role;
END;
GO
 
-- Apply the function to check profile match for every data science team member
SELECT
    d.EMP_ID,
    CONCAT(d.FIRST_NAME, ' ', d.LAST_NAME) AS EMP_NAME,
    d.ROLE                                  AS CURRENT_ROLE,
    d.EXP,
    dbo.CheckJobProfile(d.EXP)              AS EXPECTED_ROLE,
    CASE
        WHEN d.ROLE = dbo.CheckJobProfile(d.EXP)
        THEN 'MATCHES STANDARD'
        ELSE 'DOES NOT MATCH'
    END                                     AS PROFILE_STATUS
FROM data_science_team d
ORDER BY d.EXP DESC

-- TASK 15: Create an index on FIRST_NAME to improve query performance
--          for finding the employee whose FIRST_NAME is 'Eric'.
--          Check execution plan before and after.

SET STATISTICS IO ON;
SET STATISTICS TIME ON;
SELECT * FROM emp_record_table WHERE FIRST_NAME = 'Eric';

CREATE INDEX idx_first_name ON emp_record_table (FIRST_NAME);
SET STATISTICS IO ON;
SET STATISTICS TIME ON;
SELECT
    EMP_ID,
    FIRST_NAME,
    LAST_NAME,
    ROLE,
    DEPT,
    EXP,
    SALARY
FROM emp_record_table
WHERE FIRST_NAME = 'Eric';

-- TASK 16: Calculate the bonus for all employees.
--          Formula: 5% of SALARY * EMP_RATING
SELECT
    EMP_ID,
    CONCAT(FIRST_NAME, ' ', LAST_NAME)      AS EMP_NAME,
    ROLE,
    DEPT,
    SALARY,
    EMP_RATING,
    ROUND((0.05 * SALARY * EMP_RATING), 2)  AS BONUS
FROM emp_record_table
ORDER BY BONUS DESC;

-- TASK 17: Calculate the average salary distribution based on
--          continent and country.


SELECT
    CONTINENT,
    COUNTRY,
    ROUND(AVG(SALARY), 2)   AS AVG_SALARY,
    COUNT(EMP_ID)           AS TOTAL_EMPLOYEES,
    MIN(SALARY)             AS MIN_SALARY,
    MAX(SALARY)             AS MAX_SALARY
FROM emp_record_table
GROUP BY CONTINENT, COUNTRY
ORDER BY CONTINENT, AVG_SALARY DESC;
