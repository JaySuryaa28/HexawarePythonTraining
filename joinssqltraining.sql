CREATE DATABASE IF NOT EXISTS sql_joins_lab;
USE sql_joins_lab;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50) NOT NULL,
    dept_id INT NULL,
    salary INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(50) NOT NULL,
    dept_id INT NOT NULL,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

CREATE TABLE shifts (
    shift_id INT PRIMARY KEY,
    shift_name VARCHAR(50) NOT NULL
);

INSERT INTO departments VALUES
(10, 'IT'),
(20, 'HR'),
(30, 'Finance'),
(40, 'Sales');

INSERT INTO employees VALUES
(1, 'Asha', 10, 70000),
(2, 'Ravi', 20, 50000),
(3, 'Meena', 10, 65000),
(4, 'Kiran', NULL, 45000),
(5, 'Sneha', 30, 75000),
(6, 'Arjun', 20, 55000);

INSERT INTO projects VALUES
(101, 'Portal', 10),
(102, 'Analytics', 10),
(103, 'Payroll', 20),
(104, 'Budget', 30),
(105, 'CRM', 40);

INSERT INTO shifts VALUES
(1, 'Morning'),
(2, 'Evening');

SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM shifts;

SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.emp_id;

SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.emp_id;

SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY d.dept_id, e.emp_id;

SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
UNION ALL
SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL
ORDER BY dept_name, emp_name;

SELECT e.emp_name, s.shift_name
FROM employees e
CROSS JOIN shifts s
ORDER BY e.emp_id, s.shift_id;

SELECT d.dept_name, e.emp_name, e.salary
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id AND e.salary >= 60000
ORDER BY d.dept_id, e.emp_id;

SELECT d.dept_name, e.emp_name
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
WHERE e.salary >= 60000
ORDER BY d.dept_id, e.emp_id;

SELECT d.dept_name, e.emp_name
FROM departments d
INNER JOIN employees e
ON d.dept_id = e.dept_id
WHERE d.dept_id = 10
ORDER BY e.emp_id;

SELECT emp_name
FROM employees
WHERE dept_id IS NULL;

SELECT e.emp_name, d.dept_name, p.project_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
INNER JOIN projects p
ON d.dept_id = p.dept_id
ORDER BY e.emp_id, p.project_id;

SELECT d.dept_name, COUNT(e.emp_id) AS total
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY d.dept_id;

SELECT e.emp_name, d.dept_name, e.salary
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.salary DESC, e.emp_id;

SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.emp_id;

SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY e.emp_id;

SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
ORDER BY d.dept_id, e.emp_id;

SELECT e.emp_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_id IS NULL
ORDER BY e.emp_id;

SELECT d.dept_name
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL
ORDER BY d.dept_id;

SELECT e.emp_name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
UNION ALL
SELECT e.emp_name, d.dept_name
FROM employees e
RIGHT JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL
ORDER BY dept_name, emp_name;

SELECT e.emp_name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT'
ORDER BY e.emp_id;

SELECT e.emp_name, d.dept_name, e.salary
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
WHERE e.salary > 60000
ORDER BY e.salary DESC, e.emp_id;

SELECT e.emp_name, s.shift_name
FROM employees e
CROSS JOIN shifts s
ORDER BY e.emp_id, s.shift_id;

SELECT d.dept_name, e.emp_name, e.salary
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id AND e.salary >= 60000
ORDER BY d.dept_id, e.emp_id;

SELECT d.dept_name, COUNT(e.emp_id) AS total
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY d.dept_id;

SELECT d.dept_name, ROUND(AVG(e.salary), 2) AS avg_salary
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY d.dept_id;

SELECT e.emp_name, d.dept_name, p.project_name
FROM employees e
INNER JOIN departments d
ON e.dept_id = d.dept_id
INNER JOIN projects p
ON d.dept_id = p.dept_id
ORDER BY e.emp_id, p.project_id;

SELECT e.emp_name, d.dept_name, p.project_name
FROM employees e
LEFT JOIN departments d
ON e.dept_id = d.dept_id
LEFT JOIN projects p
ON d.dept_id = p.dept_id
ORDER BY e.emp_id, p.project_id;

SELECT d.dept_name, COUNT(e.emp_id) AS total
FROM departments d
INNER JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
HAVING COUNT(e.emp_id) >= 2
ORDER BY d.dept_id;

SELECT d.dept_name,
       COALESCE(SUM(e.salary), 0) AS salary_total
FROM departments d
LEFT JOIN employees e
ON d.dept_id = e.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY d.dept_id;