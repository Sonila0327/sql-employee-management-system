CREATE DATABASE emp_mngmnt_systm;

USE emp_mngmnt_systm;

CREATE TABLE department(
dep_id INT PRIMARY KEY,
dep_name VARCHAR(30),
dep_location VARCHAR(60)
);

INSERT INTO department
(dep_id, dep_name, dep_location)
VALUES
(201, 'IT', 'Sialkot'),
(202, 'Finance', 'Lahore'),
(203, 'Sales', 'Karachi'),
(204, 'Marketing', 'Islamabad'),
(205, 'HR', 'Karachi');

SELECT * FROM department;

CREATE TABLE employees(
emp_id INT PRIMARY KEY,
emp_name VARCHAR(50),
emp_age INT NOT NULL,
emp_salary INT NOT NULL,
emp_email VARCHAR(100) UNIQUE,
dep_id INT,
FOREIGN KEY (dep_id) REFERENCES department(dep_id)
);

INSERT INTO employees
(emp_id, emp_name, emp_age, emp_salary, emp_email, dep_id )
VALUES
(1, 'Areyan', 26, 85000, 'aryn03@gmail.com', 201),
(2, 'Amina', 26, 60000, 'am8903@gmail.com', 203),
(3, 'Zayan', 24, 80000, 'zyn037@gmail.com', 201),
(4, 'Ali', 29,90000, 'aly983@gmail.com', 202),
(5, 'Sara', 28,70000, 'sra6703@gmail.com', 203),
(6, 'Zurain', 22, 68000, 'Zurain987@gmail.com', 202),
(7, 'Aleyan', 20, 75000, 'alyn0327@gmail.com', 201),
(8, 'Hassan', 27, 85000,'hssn076@gmail.com', 204),
(9, 'Ayat', 28, 100000, 'ayt034@gmail.com', 205),
(10, 'Haya', 26, 65000, 'hya45@gmail.com', 204),
(11, 'Zawar', 25, 90000, 'zwr603@gmail.com', 205),
(12, 'Haaly', 23, 80000, 'haaly654@gmail.com', 205);

SELECT * FROM employees;

CREATE TABLE projects(
project_id INT PRIMARY KEY,
project_name VARCHAR(80),
budget INT NOT NULL,
dep_id INT,
FOREIGN KEY (dep_id) REFEReNCES department(dep_id)
);

INSERT INTO projects
(project_id, project_name, budget, dep_id)
VALUES
(101 , 'Employee Portal', 500000, 202),
(102 , 'Payroll System', 300000, 201),
(103 , 'Banking App', 800000, 203),
(104 , 'CRM System', 450000, 204),
(105 , 'Marketing Website', 250000, 205),
(106 , 'Inventory System', 600000, 203),
(107 , 'Attendance System', 200000, 202),
(108 , 'E-Commerce Store', 900000, 204);

SELECT * FROM projects;

SELECT e.* 
FROM employees AS e
JOIN department AS d
ON e.dep_id = d.dep_id
WHERE d.dep_name = 'IT';

SELECT * 
FROM employees
WHERE emp_salary > 70000;

SELECT 
	e.emp_name AS Employees, 
    d.dep_name AS department, 
    d.dep_location AS location
FROM employees AS e
JOIN department AS d
ON e.dep_id = d.dep_id
WHERE d.dep_location = 'Lahore';


 SELECT 
	emp_name, 
    dep_name, 
    emp_salary, 
    dep_location
 FROM employees AS e
 JOIN department AS d
 ON e.dep_id = d.dep_id
 ORDER BY e.emp_salary DESC;
 
 SELECT 
	dep_name, 
    AVG(e.emp_salary) AS average_salary 
 FROM employees AS e
 JOIN department AS d
 ON e.dep_id = d.dep_id
 GROUP BY d.dep_name;
 
 SELECT 
	dep_name, 
    COUNT(e.emp_id) AS total_employees
 FROM employees AS e
 JOIN department AS d
 ON e.dep_id = d.dep_id
 GROUP BY d.dep_name
 ORDER BY COUNT(e.emp_id) DESC
 LIMIT 1;

SELECT 
	e.emp_name, 
    d.dep_name, 
    e.emp_salary,
    d.dep_id
FROM employees AS e
JOIN department AS d
ON e.dep_id = d.dep_id
WHERE emp_salary > (
	SELECT AVG(emp_salary) 
    FROM employees
    WHERE dep_id = e.dep_id
    );
    
CREATE VIEW employee_project_details AS
SELECT 
	e.emp_name AS Employee,
    d.dep_name AS department,
    p.project_name AS project,
    p.budget AS Budget
FROM employees AS e
JOIN department AS d
ON e.dep_id = d.dep_id
JOIN projects AS p
ON d.dep_id = p.dep_id;

SELECT * FROM employee_project_details;



