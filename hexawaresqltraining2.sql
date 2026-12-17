
CREATE DATABASE IF NOT EXISTS sql_training;

USE sql_training;

SELECT DATABASE();

SHOW DATABASES;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(30) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    dept_id INT,
    salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
    city VARCHAR(40),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
) ENGINE=InnoDB;


INSERT INTO departments (dept_id, dept_name) VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Sales');
SELECT * FROM employees;
INSERT INTO employees
(emp_id, emp_name, dept_id, salary, city) VALUES
(101, 'Asha', 1, 60000, 'Bangalore'),
(102, 'Ravi', 2, 45000, 'Mysore'),
(103, 'Neha', 1, 75000, 'Bangalore'),
(104, 'Kiran', 3, 50000, 'Pune'),
(105, 'Meera', 2, 55000, 'Bangalore'),
(106, 'Arjun', NULL, 40000, NULL);

SELECT * FROM employees ORDER BY emp_id;


CREATE TABLE emp_schema (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18),
    salary DECIMAL(10,2) DEFAULT 30000.00,
    city VARCHAR(40) DEFAULT 'Bangalore'
) ENGINE=InnoDB;

SHOW TABLES;

DESCRIBE emp_schema;

SHOW CREATE TABLE emp_schema;


ALTER TABLE emp_schema ADD phone VARCHAR(15);

ALTER TABLE emp_schema MODIFY phone VARCHAR(20);

ALTER TABLE emp_schema RENAME COLUMN phone TO mobile;

ALTER TABLE emp_schema ALTER COLUMN city SET DEFAULT 'Pune';

ALTER TABLE emp_schema ALTER COLUMN city DROP DEFAULT;

ALTER TABLE emp_schema
ADD CONSTRAINT chk_salary CHECK (salary >= 0);

ALTER TABLE emp_schema DROP CHECK chk_salary;

ALTER TABLE emp_schema DROP COLUMN mobile;


-- RENAME TABLE

RENAME TABLE emp_schema TO emp_schema_v2;

SHOW TABLES;

RENAME TABLE emp_schema_v2 TO emp_schema;


-- TRUNCATE TABLE
INSERT INTO emp_schema (name, age, city)
VALUES ('Demo', 25, 'Pune');

SELECT COUNT(*) FROM emp_schema;

TRUNCATE TABLE emp_schema;

SELECT COUNT(*) FROM emp_schema;


-- DROP TABLE

DROP TABLE emp_schema;

-- DROP DATABASE sql_training;


-- CREATE VIEW

CREATE VIEW high_earners AS
SELECT emp_id, emp_name, salary
FROM employees
WHERE salary >= 60000;

SELECT * FROM high_earners ORDER BY emp_id;

DROP VIEW high_earners;


-- CREATE INDEX

CREATE INDEX idx_emp_salary
ON employees(salary);

SHOW INDEX FROM employees;

DROP INDEX idx_emp_salary ON employees;


-- ============================================
-- 5. DML - DATA MANIPULATION LANGUAGE
-- ============================================

-- INSERT ONE RECORD

START TRANSACTION;

INSERT INTO employees
(emp_id, emp_name, dept_id, salary, city)
VALUES (107, 'Vijay', 1, 48000, 'Bangalore');

-- INSERT MULTIPLE RECORDS

INSERT INTO employees
(emp_id, emp_name, dept_id, salary, city)
VALUES
(108, 'Divya', 2, 52000, 'Mysore'),
(109, 'Suman', NULL, 42000, NULL);

SELECT emp_id, emp_name, salary
FROM employees
WHERE emp_id >= 107
ORDER BY emp_id;

ROLLBACK;


-- UPDATE

SELECT * FROM employees WHERE emp_id = 101;

START TRANSACTION;

UPDATE employees
SET salary = 65000
WHERE emp_id = 101;

UPDATE employees
SET city = 'Mysore', dept_id = 2
WHERE emp_id = 101;

SELECT * FROM employees WHERE emp_id = 101;

ROLLBACK;


-- UPDATE USING EXPRESSION

UPDATE employees
SET salary = salary * 1.10
WHERE emp_id = 101;


-- DELETE

START TRANSACTION;

DELETE FROM employees
WHERE emp_id = 106;

SELECT COUNT(*) AS remaining
FROM employees;

ROLLBACK;

SELECT COUNT(*) AS restored
FROM employees;


-- INSERT INTO SELECT

CREATE TABLE employee_archive LIKE employees;

INSERT INTO employee_archive
SELECT *
FROM employees
WHERE salary >= 60000;

SELECT emp_id, emp_name
FROM employee_archive
ORDER BY emp_id;


-- INSERT ON DUPLICATE KEY UPDATE

START TRANSACTION;

INSERT INTO employees
(emp_id, emp_name, dept_id, salary, city)
VALUES (101, 'Asha', 1, 62000, 'Bangalore')
ON DUPLICATE KEY UPDATE salary = 62000;

SELECT salary
FROM employees
WHERE emp_id = 101;

ROLLBACK;


-- REPLACE

REPLACE INTO employee_archive
(emp_id, emp_name, dept_id, salary, city)
VALUES (101, 'Asha', 1, 63000, 'Bangalore');

SELECT salary
FROM employee_archive
WHERE emp_id = 101;

DROP TABLE employee_archive;


-- ============================================
-- 6. DQL / DRL - DATA RETRIEVAL
-- ============================================

-- SELECT ALL COLUMNS

SELECT * FROM employees;

-- SELECT SPECIFIC COLUMNS

SELECT emp_name, salary
FROM employees;

-- SELECT WITH ALIAS

SELECT emp_name AS employee,
       salary AS monthly_salary
FROM employees;

-- DISTINCT

SELECT DISTINCT dept_id
FROM employees;

-- SELECT WITH EXPRESSION

SELECT emp_name, salary * 12 AS annual_salary
FROM employees
WHERE emp_id = 101;


-- ============================================
-- 7. WHERE AND FILTERING OPERATORS
-- ============================================

-- EQUAL TO

SELECT * FROM employees
WHERE salary = 60000;

-- NOT EQUAL TO

SELECT * FROM employees
WHERE salary <> 60000;

SELECT * FROM employees
WHERE salary != 60000;

-- GREATER THAN

SELECT * FROM employees
WHERE salary > 50000;

-- LESS THAN

SELECT * FROM employees
WHERE salary < 50000;

-- GREATER THAN OR EQUAL TO

SELECT * FROM employees
WHERE salary >= 55000;

-- LESS THAN OR EQUAL TO

SELECT * FROM employees
WHERE salary <= 50000;

-- AND

SELECT emp_name
FROM employees
WHERE city = 'Bangalore' AND salary > 55000;

-- OR

SELECT emp_name
FROM employees
WHERE city = 'Pune' OR city = 'Mysore';

-- NOT

SELECT * FROM employees
WHERE NOT dept_id = 1;

-- BETWEEN

SELECT emp_name
FROM employees
WHERE salary BETWEEN 45000 AND 55000;

-- IN

SELECT emp_name
FROM employees
WHERE dept_id IN (1, 3);

-- NOT IN

SELECT emp_name
FROM employees
WHERE dept_id NOT IN (1, 3);

-- LIKE

SELECT emp_name
FROM employees
WHERE emp_name LIKE 'A%';

-- IS NULL

SELECT emp_name
FROM employees
WHERE dept_id IS NULL;

-- IS NOT NULL

SELECT emp_name
FROM employees
WHERE dept_id IS NOT NULL;


-- ============================================
-- 8. ORDER BY, LIMIT AND OFFSET
-- ============================================

-- ASCENDING ORDER

SELECT * FROM employees
ORDER BY salary ASC;

-- DESCENDING ORDER

SELECT * FROM employees
ORDER BY salary DESC;

-- TOP 3 SALARIES

SELECT emp_name, salary
FROM employees
ORDER BY salary DESC, emp_id ASC
LIMIT 3;

-- LIMIT AND OFFSET

SELECT emp_name
FROM employees
ORDER BY emp_id
LIMIT 2 OFFSET 2;


-- ============================================
-- 9. BUILT-IN FUNCTIONS
-- ============================================

-- UPPER

SELECT UPPER(emp_name)
FROM employees;

-- LOWER

SELECT LOWER(city)
FROM employees;

-- CHAR_LENGTH

SELECT CHAR_LENGTH(emp_name)
FROM employees;

-- ROUND

SELECT ROUND(salary, 0)
FROM employees;

-- CURRENT DATE AND TIME

SELECT NOW() AS current_datetime;

SELECT CURDATE() AS today;

-- COALESCE

SELECT emp_name,
       COALESCE(city, 'Unknown') AS city_name
FROM employees
WHERE emp_id = 106;


-- ============================================
-- 10. AGGREGATE FUNCTIONS
-- ============================================

-- COUNT

SELECT COUNT(*) FROM employees;

SELECT COUNT(dept_id) FROM employees;

-- SUM

SELECT SUM(salary)
FROM employees;

-- AVERAGE

SELECT AVG(salary)
FROM employees;

-- MINIMUM

SELECT MIN(salary)
FROM employees;

-- MAXIMUM

SELECT MAX(salary)
FROM employees;

-- COMBINED AGGREGATE FUNCTIONS

SELECT COUNT(*) AS total,
       COUNT(dept_id) AS assigned,
       SUM(salary) AS total_salary,
       ROUND(AVG(salary), 2) AS avg_salary,
       MIN(salary) AS min_salary,
       MAX(salary) AS max_salary
FROM employees;


-- ============================================
-- 11. GROUP BY AND HAVING
-- ============================================

-- GROUP BY

SELECT dept_id, COUNT(*) AS employee_count
FROM employees
GROUP BY dept_id;

-- GROUP BY WITH AVERAGE

SELECT dept_id,
       COUNT(*) AS employee_count,
       ROUND(AVG(salary), 2) AS avg_salary
FROM employees
WHERE dept_id IS NOT NULL
GROUP BY dept_id;

-- HAVING

SELECT dept_id, COUNT(*) AS employee_count
FROM employees
GROUP BY dept_id
HAVING COUNT(*) >= 2;

-- GROUP BY WITH HAVING AND ORDER BY

SELECT dept_id,
       COUNT(*) AS employee_count,
       ROUND(AVG(salary), 2) AS avg_salary
FROM employees
WHERE dept_id IS NOT NULL
GROUP BY dept_id
HAVING COUNT(*) >= 2
ORDER BY dept_id;


-- ============================================
-- 12. JOINS
-- ============================================

-- INNER JOIN

SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.emp_id;

-- LEFT JOIN

SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.emp_id;

-- RIGHT JOIN

SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY d.dept_id, e.emp_id;

-- CROSS JOIN

SELECT COUNT(*) AS pairs
FROM employees
CROSS JOIN departments;

-- FIND DEPARTMENTS WITHOUT EMPLOYEES

SELECT d.dept_name
FROM departments d
LEFT JOIN employees e
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;


-- ============================================
-- 13. SUBQUERIES
-- ============================================

-- EMPLOYEES EARNING ABOVE AVERAGE

SELECT emp_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary DESC;

-- IN SUBQUERY

SELECT emp_name
FROM employees
WHERE dept_id IN (
    SELECT dept_id
    FROM departments
    WHERE dept_name = 'IT'
);

-- EXISTS SUBQUERY

SELECT d.dept_name
FROM departments d
WHERE EXISTS (
    SELECT 1
    FROM employees e
    WHERE e.dept_id = d.dept_id
);


-- ============================================
-- 14. UNION AND UNION ALL
-- ============================================

-- UNION

SELECT dept_id
FROM employees
WHERE dept_id IS NOT NULL

UNION

SELECT dept_id
FROM departments
ORDER BY dept_id;

-- UNION ALL

SELECT dept_id
FROM employees
WHERE dept_id IS NOT NULL

UNION ALL

SELECT dept_id
FROM departments
ORDER BY dept_id;


-- FULL OUTER JOIN EQUIVALENT IN MYSQL

SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id

UNION ALL

SELECT e.emp_name, d.dept_name
FROM departments d
LEFT JOIN employees e
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL;


-- ============================================
-- 15. CTE - COMMON TABLE EXPRESSION
-- ============================================

WITH avg_pay AS (
    SELECT AVG(salary) AS av
    FROM employees
)
SELECT e.emp_name
FROM employees e
CROSS JOIN avg_pay
WHERE e.salary > avg_pay.av;


-- ============================================
-- 16. WINDOW FUNCTION
-- ============================================

SELECT emp_name, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees
ORDER BY salary_rank;


-- ============================================
-- 17. TCL - TRANSACTION CONTROL LANGUAGE
-- ============================================

-- CREATE BANK ACCOUNT TABLE

CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    holder VARCHAR(40) NOT NULL,
    balance DECIMAL(10,2) NOT NULL CHECK (balance >= 0)
) ENGINE=InnoDB;

INSERT INTO bank_accounts VALUES
(1, 'Asha', 10000),
(2, 'Ravi', 5000);


-- START TRANSACTION

START TRANSACTION;

-- TRANSFER MONEY

UPDATE bank_accounts
SET balance = balance - 2000
WHERE account_id = 1;

UPDATE bank_accounts
SET balance = balance + 2000
WHERE account_id = 2;

SELECT * FROM bank_accounts
ORDER BY account_id;

-- COMMIT

COMMIT;


-- ROLLBACK

START TRANSACTION;

UPDATE bank_accounts
SET balance = balance - 1000
WHERE account_id = 1;

ROLLBACK;

SELECT * FROM bank_accounts
ORDER BY account_id;


-- SAVEPOINT

START TRANSACTION;

UPDATE bank_accounts
SET balance = balance + 500
WHERE account_id = 1;

SAVEPOINT after_deposit;

UPDATE bank_accounts
SET balance = balance - 1000
WHERE account_id = 2;

-- ROLLBACK TO SAVEPOINT

ROLLBACK TO SAVEPOINT after_deposit;

-- RELEASE SAVEPOINT

RELEASE SAVEPOINT after_deposit;

COMMIT;

SELECT * FROM bank_accounts
ORDER BY account_id;


-- AUTOCOMMIT

SELECT @@autocommit;

SET autocommit = 0;

UPDATE bank_accounts
SET balance = balance + 100
WHERE account_id = 1;

ROLLBACK;

SET autocommit = 1;


-- TRANSACTION ISOLATION

SELECT @@transaction_isolation;

SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT * FROM bank_accounts
WHERE account_id = 1
FOR UPDATE;

ROLLBACK;


-- ============================================
-- 18. DCL - DATA CONTROL LANGUAGE
-- ============================================

-- CREATE USER

ALTER USER 'sql_student_demo'@'localhost'
IDENTIFIED BY 'Suryaa@28.';

-- GRANT SELECT PERMISSION

GRANT SELECT ON sql_training.employees
TO 'sql_student_demo'@'localhost';

-- SHOW GRANTS

SHOW GRANTS FOR 'sql_student_demo'@'localhost';

-- GRANT UPDATE PERMISSION

GRANT UPDATE ON sql_training.employees
TO 'sql_student_demo'@'localhost';

-- REVOKE UPDATE PERMISSION

REVOKE UPDATE ON sql_training.employees
FROM 'sql_student_demo'@'localhost';

SHOW GRANTS FOR 'sql_student_demo'@'localhost';


-- CREATE ROLE

CREATE ROLE 'sql_readers_demo';

-- GRANT PRIVILEGE TO ROLE

GRANT SELECT ON sql_training.departments
TO 'sql_readers_demo';

-- ASSIGN ROLE TO USER

GRANT 'sql_readers_demo'
TO 'sql_student_demo'@'localhost';

-- SET DEFAULT ROLE

SET DEFAULT ROLE 'sql_readers_demo'
TO 'sql_student_demo'@'localhost';

-- ACTIVATE DEFAULT ROLE

SET ROLE DEFAULT;

-- REVOKE ROLE

REVOKE 'sql_readers_demo'
FROM 'sql_student_demo'@'localhost';

-- REVOKE SELECT

REVOKE SELECT ON sql_training.employees
FROM 'sql_student_demo'@'localhost';

-- ALTER USER / CHANGE PASSWORD

ALTER USER 'sql_student_demo'@'localhost'
IDENTIFIED BY 'REPLACE_WITH_A_NEW_STRONG_PASSWORD';

-- DROP USER
SELECT user, host
FROM mysql.user
WHERE user = 'sql_student_demo';
DROP USER 'sql_student_demo'@'localhost';

-- DROP ROLE

DROP ROLE 'sql_readers_demo';


-- ============================================
-- 19. CRUD OPERATIONS
-- ============================================

START TRANSACTION;

-- CREATE

INSERT INTO employees
(emp_id, emp_name, dept_id, salary, city)
VALUES (110, 'Priya', 1, 58000, 'Bangalore');

-- READ

SELECT * FROM employees
WHERE emp_id = 110;

-- UPDATE

UPDATE employees
SET salary = 61000
WHERE emp_id = 110;

SELECT emp_name, salary
FROM employees
WHERE emp_id = 110;

-- DELETE

DELETE FROM employees
WHERE emp_id = 110;

SELECT COUNT(*) AS found
FROM employees
WHERE emp_id = 110;

COMMIT;


-- ============================================
-- 20. PRACTICE EXERCISES FROM THE PDF
-- ============================================

-- CREATE PRODUCTS TABLE

CREATE TABLE products_practice (
    id INT PRIMARY KEY,
    name VARCHAR(60) NOT NULL,
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT
);

-- ADD CATEGORY

ALTER TABLE products_practice
ADD category VARCHAR(30);

-- RENAME CATEGORY

ALTER TABLE products_practice
RENAME COLUMN category TO product_type;

-- INSERT PRODUCTS

INSERT INTO products_practice
(id, name, price, stock, product_type)
VALUES
(1, 'Laptop', 50000, 10, 'Electronics'),
(2, 'Mouse', 500, 50, 'Accessories');

-- UPDATE MOUSE PRICE

UPDATE products_practice
SET price = 650
WHERE id = 2;

-- DELETE LAPTOP

DELETE FROM products_practice
WHERE id = 1;

-- BANGALORE EMPLOYEES WITH SALARY ABOVE 55000

SELECT emp_name
FROM employees
WHERE city = 'Bangalore' AND salary > 55000;

-- SECOND HIGHEST DISTINCT SALARY

SELECT DISTINCT salary
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 1;

-- EMPLOYEE COUNT INCLUDING EMPTY DEPARTMENTS

SELECT d.dept_name, COUNT(e.emp_id) AS total
FROM departments d
LEFT JOIN employees e
ON e.dept_id = d.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY d.dept_id;

-- SALARY GREATER THAN COMPANY AVERAGE

SELECT emp_name
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- ROLLBACK SALARY CHANGE

START TRANSACTION;

UPDATE employees
SET salary = 90000
WHERE emp_id = 101;

ROLLBACK;

-- BANK BALANCE UPDATE WITH SAVEPOINT

START TRANSACTION;

UPDATE bank_accounts
SET balance = balance + 1000
WHERE account_id = 2;

SAVEPOINT credited;

UPDATE bank_accounts
SET balance = balance - 200
WHERE account_id = 1;

ROLLBACK TO SAVEPOINT credited;

COMMIT;

-- CREATE PRACTICE READ-ONLY USER

CREATE USER 'practice_reader_demo'@'localhost'
IDENTIFIED BY 'REPLACE_WITH_A_STRONG_PASSWORD';

GRANT SELECT ON sql_training.employees
TO 'practice_reader_demo'@'localhost';

SHOW GRANTS FOR 'practice_reader_demo'@'localhost';

REVOKE SELECT ON sql_training.employees
FROM 'practice_reader_demo'@'localhost';

DROP USER 'practice_reader_demo'@'localhost';

-- DROP PRACTICE TABLE

SHOW TABLES LIKE 'products_practice';

DROP TABLE products_practice;


-- ============================================
-- 21. EXPLAIN - QUERY EXECUTION PLAN
-- ============================================

EXPLAIN
SELECT emp_id, emp_name
FROM employees
WHERE emp_id = 101;
