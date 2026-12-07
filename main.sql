CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

INSERT INTO departments (department_name)
VALUES
    ('Human Resources'),
    ('Finance'),
    ('Engineering'),
    ('Marketing'),
    ('Sales'),
    ('Customer Support'),
    ('Research and Development'),
    ('IT'),
    ('Legal'),
    ('Operations');

SELECT * FROM departments;


CREATE TABLE employees(
  employee_id SERIAL NOT NULL PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  bio text,
  phone_no VARCHAR(15),
  job_title VARCHAR(50) NOT NULL,
  salary INT NOT NULL CHECK(salary > 0),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  hire_date DATE NOT NULL,
  last_login TIMESTAMP,
  employee_status VARCHAR(20) NOT NULL DEFAULT 'active' CHECK (employee_status IN ('active', 'on-leave', 'terminated')),

  department_id INT REFERENCES departments(department_id), --F. key of department table in employee table

  manager_id INT REFERENCES employees(employee_id) -- self REFERENCES because manger ishimself an empoyee
);


INSERT INTO employees
  (first_name, last_name, email, bio, phone_no, job_title, salary,
   is_active, hire_date, last_login, employee_status, department_id, manager_id)
VALUES
-- id 1: CEO, no department, no manager
('Arjun',     'Mehta',     'arjun.mehta@ecomm.com',     'Founder and CEO, 15 years in e-commerce',      '9876543210', 'CEO',                 4500000, TRUE,  '2018-01-15', '2026-12-06 09:15:00', 'active',     NULL, NULL),
-- ids 2-6: department managers, report to the CEO
('Priya',     'Sharma',    'priya.sharma@ecomm.com',    'Leads hiring and employee welfare',            '9823456712', 'HR Manager',          1800000, TRUE,  '2019-03-01', '2026-12-05 18:40:00', 'active',     1,    1),
('Rohan',     'Verma',     'rohan.verma@ecomm.com',     NULL,                                           '9811122233', 'Finance Manager',     2000000, TRUE,  '2019-06-10', '2026-12-06 11:05:00', 'active',     2,    1),
('Ananya',    'Iyer',      'ananya.iyer@ecomm.com',     'Backend architect, loves distributed systems', '9900112233', 'Engineering Manager', 3200000, TRUE,  '2019-08-20', '2026-12-06 22:30:00', 'active',     3,    1),
('Vikram',    'Singh',     'vikram.singh@ecomm.com',    'Brand and growth strategist',                  NULL,         'Marketing Manager',   1700000, TRUE,  '2020-02-01', '2026-12-04 10:00:00', 'on-leave',   4,    1),
('Neha',      'Gupta',     'neha.gupta@ecomm.com',      NULL,                                           '9765432109', 'Sales Manager',       1900000, TRUE,  '2020-05-18', NULL,                  'active',     5,    1),
-- ids 7-15: staff
('Karan',     'Malhotra',  'karan.malhotra@ecomm.com',  'Handles onboarding',                           '9812345670', 'HR Executive',         600000, TRUE,  '2022-07-11', '2026-12-03 14:20:00', 'active',     1,    2),
('Sneha',     'Patil',     'sneha.patil@ecomm.com',     NULL,                                           NULL,         'Accountant',           700000, TRUE,  '2021-09-01', '2026-12-06 16:45:00', 'active',     2,    3),
('Aditya',    'Kulkarni',  'aditya.kulkarni@ecomm.com', 'Full stack developer, MERN',                   '9988776655', 'Software Engineer',   1200000, TRUE,  '2022-01-10', '2026-12-06 23:50:00', 'active',     3,    4),
('Ishita',    'Joshi',     'ishita.joshi@ecomm.com',    NULL,                                           '9870012345', 'Software Engineer',   1100000, TRUE,  '2023-07-03', '2026-12-07 00:20:00', 'active',     3,    4),
('Rahul',     'Nair',      'rahul.nair@ecomm.com',      'Fresher, joined from campus',                  NULL,         'Junior Developer',     650000, TRUE,  '2026-11-24', NULL,                  'active',     3,    4),
('Pooja',     'Reddy',     'pooja.reddy@ecomm.com',     NULL,                                           '9845098450', 'Marketing Executive',  550000, FALSE, '2021-04-12', '2025-08-30 17:00:00', 'terminated', 4,    5),
('Amit',      'Chauhan',   'amit.chauhan@ecomm.com',    'Top performer Q3 2026',                        '9898989898', 'Sales Executive',      500000, TRUE,  '2023-02-15', '2026-12-05 19:10:00', 'active',     5,    6),
('Divya',     'Menon',     'divya.menon@ecomm.com',     NULL,                                           '9123456780', 'Sales Executive',      480000, TRUE,  '2024-06-01', '2026-11-28 12:00:00', 'active',     5,    6),
('Siddharth', 'Rao',       'siddharth.rao@ecomm.com',   'Contract data analyst',                        NULL,         'Data Analyst',         900000, TRUE,  '2025-03-10', '2026-12-01 09:30:00', 'active',     NULL, 4);


SELECT * FROM employees;


SELECT first_name, last_name FROM employees WHERE last_login IS NULL;


SELECT e.first_name AS employee, m.first_name AS manager FROM employees e
LEFT JOIN employees m ON e.manager_id=m.employee_id;




SELECT first_name FROM employees WHERE manager_id IS NULL;


SELECT e.first_name, e.salary, m.first_name AS manager, m.salary AS manager_salary FROM employees e JOIN employees m ON e.manager_id=m.employee_id WHERE e.salary > m.salary;



SELECT e.first_name FROM employees e LEFT JOIN employees m ON m.manager_id=e.employee_id where m.employee_id IS NULL;


SELECT e.first_name, d.department_name FROM employees e LEFT JOIN departments d ON e.department_id=d.department_id;


SELECT e.first_name , d.department_name
FROM employees e LEFT JOIN departments d ON e.department_id=d.department_id
WHERE department_name = 'Engineering';

--DDL concept (data definition language) - ALTER TABLE command to add, rename and drop column

ALTER TABLE employees
ADD COLUMN notes VARCHAR(100) NOT NULL DEFAULT 'No notes available';


SELECT * FROM employees;


ALTER TABLE employees
RENAME COLUMN notes TO remarks;

ALTER TABLE employees
DROP COLUMN remarks;
