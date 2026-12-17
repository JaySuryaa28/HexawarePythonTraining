CREATE DATABASE IF NOT EXISTS EmployeeDB;
SHOW DATABASES;
USE EmployeeDB;
SELECT DATABASE();
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;
USE EmployeeDB;

SHOW TABLES;
DESC Department;
CREATE TABLE Employee (
    eid INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT NOT NULL CHECK (age BETWEEN 18 AND 65),
    salary DECIMAL(10,2) NOT NULL CHECK (salary >= 0),
    designation VARCHAR(50) NOT NULL,
    dept_id INT,
    manager_id INT,
    joining_date DATE NOT NULL,
    email VARCHAR(100) UNIQUE,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id),
    FOREIGN KEY (manager_id) REFERENCES Employee(eid)
) ENGINE=InnoDB;

SHOW TABLES;
DESC Employee;

INSERT INTO Department VALUES
(10, 'Engineering'),
(20, 'Quality Assurance'),
(30, 'Operations'),
(40, 'Finance');
SELECT * FROM Department;

INSERT INTO Employee
(eid, name, age, salary, designation, dept_id, manager_id,
 joining_date, email)
VALUES
(1, 'Kiran', 30, 60000, 'Manager', 10, NULL,
 '2021-01-10', 'kiran@example.com'),
(2, 'Arjun', 35, 75000, 'Manager', 30, NULL,
 '2020-03-15', 'arjun@example.com');

 INSERT INTO Employee
(eid, name, age, salary, designation, dept_id, manager_id,
 joining_date, email)
VALUES
(3, 'Rahul', 25, 35000, 'Developer', 10, 1,
 '2023-06-01', 'rahul@example.com'),
(4, 'Priya', 28, 45000, 'Tester', 20, 1,
 '2022-08-12', 'priya@example.com'),
(5, 'Sneha', 24, 30000, 'Developer', 10, 1,
 '2024-01-08', NULL),
(6, 'Meera', 29, 50000, 'Analyst', NULL, 2,
 '2022-11-05', 'meera@example.com');

 SELECT * FROM Employee;

 START TRANSACTION;

INSERT INTO Employee
(name, age, salary, designation, dept_id, joining_date)
VALUES
('Anita', 26, 38000, 'Tester', 20, '2025-01-10');

SELECT LAST_INSERT_ID() AS new_id;

ROLLBACK;
START TRANSACTION;

INSERT INTO Employee
(name, age, salary, designation, joining_date)
VALUES
('Varun', 25, 32000, 'Developer', '2025-02-01'),
('Neha', 27, 42000, 'Tester', '2025-02-02');

SELECT ROW_COUNT() AS inserted_rows;

ROLLBACK;

CREATE TEMPORARY TABLE ManagerNames (
    name VARCHAR(100)
);

INSERT INTO ManagerNames (name)
SELECT name
FROM Employee
WHERE designation = 'Manager';

SELECT * FROM ManagerNames;

DROP TEMPORARY TABLE ManagerNames;
USE EmployeeDB;

SELECT * FROM Employee
ORDER BY eid;

SELECT name, salary
FROM Employee
ORDER BY eid;

SELECT *
FROM Employee
WHERE eid = 3;

SELECT *
FROM Employee
WHERE name = 'Priya';

SELECT
    name AS employee_name,
    salary * 12 AS annual_salary
FROM Employee
WHERE eid = 3;

SELECT name
FROM Employee
WHERE salary >= 45000;

SELECT name
FROM Employee
WHERE age > 25 AND salary > 40000;

SELECT name
FROM Employee
WHERE (designation = 'Manager' OR designation = 'Developer')
AND salary >= 35000;

SELECT name
FROM Employee
WHERE NOT designation = 'Manager';

SELECT name, salary
FROM Employee
WHERE salary BETWEEN 30000 AND 50000;

SELECT name, designation
FROM Employee
WHERE designation IN ('Manager', 'Tester');

SELECT name, designation
FROM Employee
WHERE designation NOT IN ('Manager', 'Tester');

SELECT name FROM Employee
WHERE name LIKE 'S%';

SELECT name FROM Employee
WHERE name LIKE '%a';

SELECT name FROM Employee
WHERE name LIKE '%ra%';

SELECT name
FROM Employee
WHERE name LIKE '_a%';

SELECT name, joining_date
FROM Employee
WHERE joining_date >= '2022-01-01'
AND joining_date < '2023-01-01';


SELECT name
FROM Employee
WHERE email IS NULL;

SELECT name
FROM Employee
WHERE dept_id IS NOT NULL;

SELECT name,
       COALESCE(email, 'Not provided') AS contact
FROM Employee
WHERE eid = 5;

SELECT UPPER(name),
       CHAR_LENGTH(name),
       CONCAT(name, ' - ', designation) AS label
FROM Employee
WHERE eid = 3;

SELECT ROUND(salary * 1.075, 2) AS proposed_salary,
       YEAR(joining_date) AS joined_year
FROM Employee
WHERE eid = 3;

SELECT CURRENT_DATE();

SELECT name, salary
FROM Employee
ORDER BY salary DESC;

SELECT name, designation, salary
FROM Employee
ORDER BY designation ASC, salary DESC, eid ASC;

SELECT name, salary
FROM Employee
ORDER BY salary DESC, eid ASC
LIMIT 3;

SELECT eid, name
FROM Employee
ORDER BY eid
LIMIT 2 OFFSET 2;

SELECT DISTINCT designation
FROM Employee
ORDER BY designation;

START TRANSACTION;

SELECT eid, name, salary
FROM Employee
WHERE eid = 3;

UPDATE Employee
SET salary = 40000
WHERE eid = 3;

SELECT eid, name, salary
FROM Employee
WHERE eid = 3;

ROLLBACK;


START TRANSACTION;

UPDATE Employee
SET salary = 42000,
    designation = 'Senior Developer'
WHERE eid = 3;

SELECT * FROM Employee
WHERE eid = 3;

ROLLBACK;


START TRANSACTION;

UPDATE Employee
SET salary = salary + 5000
WHERE dept_id = 10;

SELECT name, salary
FROM Employee
WHERE dept_id = 10;

ROLLBACK;

START TRANSACTION;

UPDATE Employee
SET designation = 'Experienced Tester'
WHERE designation = 'Tester'
AND salary >= 40000;

SELECT name, designation, salary
FROM Employee;

ROLLBACK;


START TRANSACTION;

DELETE FROM Employee
WHERE eid = 5;

SELECT * FROM Employee;

ROLLBACK;


START TRANSACTION;

DELETE FROM Employee
WHERE salary < 35000;

SELECT * FROM Employee;

ROLLBACK;


START TRANSACTION;

DELETE FROM Employee
WHERE dept_id = 20;

SELECT * FROM Employee;

ROLLBACK;

START TRANSACTION;

UPDATE Employee
SET manager_id = NULL;

DELETE FROM Employee
WHERE eid = 5;

SELECT * FROM Employee;

ROLLBACK;

START TRANSACTION;

UPDATE Employee
SET manager_id = NULL;

DELETE FROM Employee;

SELECT * FROM Employee;

ROLLBACK;

SELECT COUNT(*) AS total_employees
FROM Employee;


SELECT SUM(salary) AS total_salary
FROM Employee;


SELECT AVG(salary) AS average_salary
FROM Employee;

SELECT MIN(salary) AS minimum_salary,
       MAX(salary) AS maximum_salary
FROM Employee;

SELECT dept_id,
       COUNT(*) AS employee_count
FROM Employee
GROUP BY dept_id;

SELECT designation,
       AVG(salary) AS average_salary
FROM Employee
GROUP BY designation;

SELECT designation,
       COUNT(*) AS employee_count
FROM Employee
GROUP BY designation
HAVING COUNT(*) > 1;

SELECT Employee.eid,
       Employee.name,
       Department.dept_name
FROM Employee
INNER JOIN Department
ON Employee.dept_id = Department.dept_id;


SELECT Employee.name,
       Department.dept_name
FROM Employee
LEFT JOIN Department
ON Employee.dept_id = Department.dept_id;


SELECT Employee.name,
       Department.dept_name
FROM Employee
RIGHT JOIN Department
ON Employee.dept_id = Department.dept_id;

SELECT Employee.name,
       Department.dept_name
FROM Employee
INNER JOIN Department
ON Employee.dept_id = Department.dept_id
WHERE Department.dept_name = 'Engineering';


SELECT Employee.name,
       Department.dept_name,
       Employee.salary
FROM Employee
INNER JOIN Department
ON Employee.dept_id = Department.dept_id
ORDER BY Department.dept_name ASC;


SELECT
    E.name AS employee_name,
    M.name AS manager_name
FROM Employee E
LEFT JOIN Employee M
ON E.manager_id = M.eid;


SELECT
    E.eid,
    E.name,
    E.designation,
    D.dept_name,
    E.salary
FROM Employee E
INNER JOIN Department D
ON E.dept_id = D.dept_id
ORDER BY E.eid;

SELECT E.name, E.salary, E.dept_id
FROM Employee E
WHERE E.salary > (
    SELECT AVG(E2.salary)
    FROM Employee E2
    WHERE E2.dept_id = E.dept_id
);


SELECT name
FROM Employee
WHERE dept_id = (
    SELECT dept_id
    FROM Department
    WHERE dept_name = 'Engineering'
);

SELECT name, salary
FROM Employee
WHERE salary = (
    SELECT MAX(salary)
    FROM Employee
);


SELECT name, salary
FROM Employee
WHERE salary > (
    SELECT AVG(salary)
    FROM Employee
);


SELECT name, salary
FROM Employee
WHERE salary = (
    SELECT MIN(salary)
    FROM Employee
);

SELECT name, dept_id
FROM Employee
WHERE dept_id IN (
    SELECT DISTINCT dept_id
    FROM Employee
    WHERE dept_id IS NOT NULL
);


SELECT name, salary
FROM Employee
WHERE salary > ANY (
    SELECT salary
    FROM Employee
    WHERE dept_id = 20
);


SELECT name, salary
FROM Employee
WHERE salary > ALL (
    SELECT salary
    FROM Employee
    WHERE dept_id = 20
);


SELECT E.name, E.salary
FROM Employee E
WHERE EXISTS (
    SELECT 1
    FROM Department D
    WHERE D.dept_id = E.dept_id
    AND D.dept_name = 'Engineering'
);


SELECT name FROM Employee
WHERE designation = 'Developer'

UNION

SELECT name FROM Employee
WHERE designation = 'Tester';


SELECT name FROM Employee
WHERE designation = 'Developer'

UNION ALL

SELECT name FROM Employee
WHERE designation = 'Tester';

CREATE VIEW EmployeeDetails AS
SELECT eid, name, age, salary, designation
FROM Employee;

SELECT * FROM EmployeeDetails;


SELECT name, salary
FROM EmployeeDetails
WHERE salary > 40000;


CREATE OR REPLACE VIEW EmployeeDetails AS
SELECT eid, name, age, salary, designation, dept_id
FROM Employee;

DROP VIEW EmployeeDetails;

CREATE INDEX idx_employee_name
ON Employee(name);

CREATE INDEX idx_employee_salary
ON Employee(salary);

SHOW INDEX FROM Employee;

SELECT *
FROM Employee
WHERE name = 'Rahul';

DROP INDEX idx_employee_name
ON Employee;


ALTER TABLE Employee
ADD CONSTRAINT unique_employee_email
UNIQUE (email);

ALTER TABLE Employee
ADD CONSTRAINT check_employee_salary
CHECK (salary > 0);

ALTER TABLE Employee
MODIFY designation VARCHAR(50) NOT NULL;

ALTER TABLE Employee
ADD phone VARCHAR(15);

ALTER TABLE Employee
DROP COLUMN phone;

START TRANSACTION;

UPDATE Employee
SET salary = salary + 1000
WHERE eid = 3;

ROLLBACK;

SELECT salary
FROM Employee
WHERE eid = 3;

START TRANSACTION;

UPDATE Employee
SET salary = 36000
WHERE eid = 3;

SAVEPOINT first_change;

UPDATE Employee
SET salary = 46000
WHERE eid = 4;

ROLLBACK TO SAVEPOINT first_change;

SELECT eid, salary
FROM Employee
WHERE eid IN (3, 4);

ROLLBACK;

ROLLBACK;

START TRANSACTION;

UPDATE Employee
SET salary = 36000
WHERE eid = 3;

SAVEPOINT first_change;

UPDATE Employee
SET salary = 46000
WHERE eid = 4;

ROLLBACK TO SAVEPOINT first_change;

SELECT eid, salary
FROM Employee
WHERE eid IN (3, 4);

ROLLBACK;


CREATE TABLE CommitLab (
    eid INT PRIMARY KEY,
    salary DECIMAL(10,2)
);

INSERT INTO CommitLab
SELECT eid, salary FROM Employee;

START TRANSACTION;

UPDATE CommitLab
SET salary = salary + 1000
WHERE eid = 3;

COMMIT;

SELECT * FROM CommitLab;

DROP TABLE CommitLab;


SHOW INDEX FROM Employee;

CREATE INDEX idx_employee_salary
ON Employee(salary);

EXPLAIN
SELECT name, salary
FROM Employee
WHERE salary >= 50000;

CREATE INDEX idx_employee_role_salary
ON Employee(designation, salary);

EXPLAIN
SELECT name
FROM Employee
WHERE designation = 'Developer'
AND salary > 30000;

DROP INDEX idx_employee_salary ON Employee;

DROP INDEX idx_employee_role_salary ON Employee;


CREATE OR REPLACE VIEW EmployeeSummary AS
SELECT
    e.eid,
    e.name,
    e.salary,
    d.dept_name
FROM Employee e
LEFT JOIN Department d
ON e.dept_id = d.dept_id;

SELECT *
FROM EmployeeSummary
ORDER BY eid;


SELECT name, salary
FROM EmployeeSummary
WHERE salary >= 60000;


WITH HighSalary AS (
    SELECT name, salary
    FROM Employee
    WHERE salary >= 50000
)
SELECT *
FROM HighSalary
ORDER BY salary DESC;

DROP VIEW EmployeeSummary;

SELECT
    name,
    salary,
    ROW_NUMBER() OVER(ORDER BY salary DESC, eid) AS row_num,
    DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_rank
FROM Employee
ORDER BY salary DESC, eid;

SELECT
    name,
    designation,
    salary,
    AVG(salary) OVER(PARTITION BY designation) AS role_avg
FROM Employee
ORDER BY eid;

WITH ranked AS (
    SELECT
        name,
        designation,
        salary,
        ROW_NUMBER() OVER(
            PARTITION BY designation
            ORDER BY salary DESC, eid
        ) AS rn
    FROM Employee
)
SELECT name, designation, salary
FROM ranked
WHERE rn = 1;

CREATE PROCEDURE GetAllEmployees()
SELECT eid, name, salary
FROM Employee
ORDER BY eid;

CALL GetAllEmployees();

CREATE PROCEDURE GetEmployeeById(IN p_eid INT)
SELECT *
FROM Employee
WHERE eid = p_eid;

CALL GetEmployeeById(3);


CREATE PROCEDURE GetEmployeeCount(OUT p_count INT)
SELECT COUNT(*) INTO p_count
FROM Employee;

CALL GetEmployeeCount(@total);

SELECT @total;

DROP PROCEDURE GetAllEmployees;
DROP PROCEDURE GetEmployeeById;
DROP PROCEDURE GetEmployeeCount;

CREATE TABLE SalaryAudit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    eid INT NOT NULL,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TRIGGER trg_salary_audit
AFTER UPDATE ON Employee
FOR EACH ROW
INSERT INTO SalaryAudit(eid, old_salary, new_salary)
SELECT OLD.eid, OLD.salary, NEW.salary
WHERE OLD.salary <> NEW.salary;


START TRANSACTION;

UPDATE Employee
SET salary = 36000
WHERE eid = 3;

SELECT eid, old_salary, new_salary
FROM SalaryAudit;

ROLLBACK;

DROP TRIGGER trg_salary_audit;

DROP TABLE SalaryAudit;

CREATE USER 'employee_app'@'localhost'
IDENTIFIED BY 'YourStrongPassword123!';

GRANT SELECT, INSERT, UPDATE, DELETE
ON EmployeeDB.Employee
TO 'employee_app'@'localhost';

SHOW GRANTS FOR 'employee_app'@'localhost';


REVOKE DELETE
ON EmployeeDB.Employee
FROM 'employee_app'@'localhost';

DROP USER 'employee_app'@'localhost';

USE EmployeeRestore;

SHOW TABLES;

SELECT * FROM Employee;

SELECT * FROM Employee;

