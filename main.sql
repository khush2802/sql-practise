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




-- Create categories table
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    description TEXT
);

-- Create products table
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    product_name VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price > 0),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at DATE NOT NULL DEFAULT CURRENT_DATE
);

-- Create customers table
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    city VARCHAR(50),
    country VARCHAR(50) NOT NULL DEFAULT 'USA',
    signup_date DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points INT NOT NULL DEFAULT 0,
    referred_by INT REFERENCES customers(customer_id)
);

-- Create orders table
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    employee_id INT REFERENCES employees(employee_id),
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    status VARCHAR(20) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'processing', 'completed', 'cancelled')),
    shipping_city VARCHAR(50),
    notes TEXT
);

-- Create order_items table
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price > 0)
);

-- Create payments table
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    payment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    amount NUMERIC(10, 2) NOT NULL CHECK (amount > 0),
    payment_method VARCHAR(30) NOT NULL CHECK (payment_method IN ('credit card', 'debit card', 'paypal', 'cod', 'upi', 'net banking', 'bank transfer', 'gift card', 'wallet')),
    status VARCHAR(20) NOT NULL DEFAULT 'success' CHECK (status IN ('success', 'failed', 'refunded'))
);

SELECT 'employees' AS table_name, COUNT(*) AS row_count FROM employees
UNION ALL
SELECT 'categories', COUNT(*) FROM categories
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;




INSERT INTO customers(
  first_name, last_name, email, phone, city, country)

VALUES(
  'khush', 'meena', 'khush.meena@example.com', '1234567890', 'New York', 'USA'
)


SELECT * FROM customers

SELECT * FROM categories



INSERT INTO categories(
  category_name, description
)
VALUES(
  'Electronics', 'Devices and gadgets including phones, laptops, and accessories'
),
(
  'Clothing', 'Apparel for men, women, and children'
),
(
  'Home & Kitchen', 'Furniture, appliances, and kitchenware'
),
(
  'Books', 'Fiction, non-fiction, educational, and more'
),
(
  'Sports & Outdoors', 'Equipment and gear for various sports and outdoor activities'
);


SELECT * FROM products;

INSERT INTO products (category_id, product_name, price, stock_quantity, is_active)
VALUES
    (1, 'Wireless Mouse', 799.00, 150, TRUE),
    (1, 'Mechanical Keyboard', 3499.00, 80, TRUE),
    (2, 'Cotton T-Shirt', 499.50, 200, TRUE),
    (2, 'Denim Jacket', 2499.00, 45, TRUE),
    (3, 'Stainless Steel Bottle', 599.00, 120, TRUE),
    (3, 'Non-Stick Frying Pan', 1299.00, 60, TRUE),
    (4, 'SQL for Beginners', 699.00, 90, TRUE),
    (5, 'Yoga Mat', 899.00, 110, TRUE);



UPDATE products
SET stock_quantity=99
WHERE product_id=1;


UPDATE products
SET is_active=FALSE;

UPDATE products
SET price = price+1000;


SELECT * FROM orders;

SELECT * FROM order_items WHERE order_id=1;

DELETE FROM orders
WHERE order_id=1;



-- ============================================================
-- Sample data for customers, orders, order_items, payments
-- (customer_id 1 = khush; new customers get ids 2-8)
-- ============================================================

--DML data manipulation lang (insert, update, delete)

INSERT INTO customers (first_name, last_name, email, phone, city, country, signup_date, loyalty_points, referred_by)
VALUES
    ('Aarav',  'Kapoor', 'aarav.kapoor@example.com', '9000000001', 'Mumbai',    'India', '2026-01-10', 120, NULL),
    ('Diya',   'Rao',    'diya.rao@example.com',     '9000000002', 'Bengaluru', 'India', '2026-02-14',  80, 2),
    ('Kabir',  'Shah',   'kabir.shah@example.com',   NULL,         'Ahmedabad', 'India', '2026-03-03',   0, NULL),
    ('Meera',  'Nair',   'meera.nair@example.com',   '9000000004', 'Kochi',     'India', '2026-04-21', 300, 2),
    ('Rohit',  'Das',    'rohit.das@example.com',    '9000000005', 'Kolkata',   'India', '2026-06-30',  45, 4),
    ('Sara',   'Khan',   'sara.khan@example.com',    '9000000006', 'Delhi',     'India', '2026-08-18',  10, NULL),
    ('Tanvi',  'Joshi',  'tanvi.joshi@example.com',  '9000000007', 'Pune',      'India', '2026-10-02',   0, 5);

INSERT INTO orders (customer_id, employee_id, order_date, status, shipping_city, notes)
VALUES
    (1, 6,    '2026-09-05', 'completed',  'New York',  NULL),
    (2, 6,    '2026-09-12', 'completed',  'Mumbai',    'Gift wrap requested'),
    (3, 7,    '2026-10-01', 'completed',  'Bengaluru', NULL),
    (4, 7,    '2026-10-15', 'cancelled',  'Ahmedabad', 'Customer changed mind'),
    (5, 6,    '2026-10-28', 'completed',  'Kochi',     NULL),
    (2, 8,    '2026-11-03', 'processing', 'Mumbai',    NULL),
    (6, NULL, '2026-11-10', 'pending',    'Kolkata',   'Online order, no rep assigned'),
    (7, 6,    '2026-11-18', 'completed',  'Delhi',     NULL),
    (8, 7,    '2026-12-01', 'pending',    'Pune',      'Deliver after 6 PM'),
    (5, 8,    '2026-12-05', 'processing', 'Kochi',     NULL);

-- unit_price = original product price at time of sale
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES
    (1, 1, 1,  799.00),
    (1, 7, 2,  699.00),
    (2, 3, 3,  499.50),
    (3, 2, 1, 3499.00),
    (3, 1, 1,  799.00),
    (4, 4, 1, 2499.00),
    (5, 5, 2,  599.00),
    (5, 6, 1, 1299.00),
    (6, 8, 1,  899.00),
    (6, 3, 2,  499.50),
    (7, 2, 1, 3499.00),
    (8, 4, 1, 2499.00),
    (8, 7, 1,  699.00),
    (9, 6, 2, 1299.00),
    (10, 8, 3,  899.00);

INSERT INTO payments (order_id, payment_date, amount, payment_method, status)
VALUES
    (1, '2026-09-05', 2197.00, 'credit card',  'success'),
    (2, '2026-09-12', 1498.50, 'upi',          'success'),
    (3, '2026-10-01', 4298.00, 'debit card',   'success'),
    (4, '2026-10-15', 2499.00, 'paypal',       'refunded'),
    (5, '2026-10-28', 2497.00, 'net banking',  'success'),
    (6, '2026-11-03', 1898.00, 'wallet',       'success'),
    (7, '2026-11-10', 3499.00, 'credit card',  'failed'),
    (8, '2026-11-18', 3198.00, 'cod',          'success'),
    (10,'2026-12-05', 2697.00, 'upi',          'success');

-- Practice queries
SELECT o.order_id, c.first_name, c.last_name, o.status,
       SUM(oi.quantity * oi.unit_price) AS order_total
FROM orders o
JOIN customers c    ON c.customer_id = o.customer_id
JOIN order_items oi ON oi.order_id   = o.order_id
GROUP BY o.order_id, c.first_name, c.last_name, o.status
ORDER BY o.order_id;

SELECT * FROM customers;

UPDATE customers SET country = 'USA',         city = 'Chicago'    WHERE customer_id = 5;
UPDATE customers SET country = 'England',     city = 'London'     WHERE customer_id = 6;
UPDATE customers SET country = 'New Zealand', city = 'Auckland'   WHERE customer_id = 7;
UPDATE customers SET country = 'England',     city = 'Manchester' WHERE customer_id = 8;

SELECT * FROM customers ORDER BY customer_id;



SELECT DISTINCT country FROM customers;


SELECT * FROM products;


SELECT * FROM products WHERE stock_quantity > 100 OR price < 2000;


INSERT INTO categories(category_name, description)
VALUES
('Toys & Games', 'Toys, board games, puzzles, and games for all ages'),
('Beauty & Personal Care', 'Skincare, makeup, haircare, and grooming products'),
('Health & Wellness', 'Vitamins, supplements, and fitness wellness products'),
('Automotive', 'Car accessories, parts, and maintenance products'),
('Grocery', 'Packaged foods, beverages, and daily essentials'),
('Office Supplies', 'Stationery, printers, and workspace essentials'),
('Pet Supplies', 'Food, toys, and accessories for pets'),
('Garden & Tools', 'Gardening equipment, hand tools, and power tools');

SELECT * FROM categories;


SELECT * FROM products WHERE category_id IN (1, 2, 3);



SELECT * FROM products  WHERE product_name LIKE '%Steel%';

SELECT * FROM products  ;


SELECT * FROM customers;


SELECT first_name, last_name, COALESCE(phone, 'N/A') FROM customers;

÷

SELECT * FROM products
ORDER BY product_id
LIMIT 3
OFFSET 6;


-- off-set = (pg - 1) * 10 BE for calculationand pg num will be send by FE



-- JOINS

SELECT * FROM orders o
JOIN employees e ON o.employee_id=e.employee_id;


SELECT * FROM orders o
LEFT JOIN employees e ON
o.employee_id=e.employee_id;


SELECT * FROM orders o
RIGHT JOIN employees e ON
o.employee_id=e.employee_id;



SELECT * FROM orders o
FULL OUTER JOIN employees e ON
o.employee_id=e.employee_id;


SELECT * FROM
customers c LEFT JOIN
orders o ON
c.customer_id=o.customer_id WHERE o.status IS NULL;



SELECT COUNT(*) FROM customers;


SELECT COUNT(DISTINCT country) FROM customers;
-- ============================================================
-- AGGREGATION FUNCTIONS
-- ============================================================
-- Aggregate functions operate on a set of rows and return a single value.
--
-- ---------- Standard (ANSI SQL) aggregate functions ----------
-- COUNT(*)                  : number of rows
-- COUNT(column)             : number of non-NULL values in a column
-- COUNT(DISTINCT column)    : number of distinct non-NULL values
-- SUM(column)               : total of the values
-- AVG(column)               : average of the values
-- MIN(column)               : smallest value
-- MAX(column)               : largest value
-- EVERY(condition)          : TRUE if all rows satisfy the condition (BOOL_AND in PostgreSQL)
-- ANY(condition) / SOME()   : TRUE if any row satisfies the condition
-- STDDEV_POP(column)        : population standard deviation
-- STDDEV_SAMP(column)       : sample standard deviation
-- VAR_POP(column)           : population variance
-- VAR_SAMP(column)          : sample variance
-- COVAR_POP(y, x)           : population covariance
-- COVAR_SAMP(y, x)          : sample covariance
-- CORR(y, x)                : correlation coefficient
-- REGR_SLOPE(y, x)          : slope of linear regression line
-- REGR_INTERCEPT(y, x)      : y-intercept of linear regression line
-- REGR_COUNT(y, x)          : number of non-NULL pairs
-- REGR_R2(y, x)             : coefficient of determination
-- REGR_AVGX(y, x)           : average of x
-- REGR_AVGY(y, x)           : average of y
-- REGR_SXX(y, x)            : sum of squares of x
-- REGR_SYY(y, x)            : sum of squares of y
-- REGR_SXY(y, x)            : sum of products x*y
-- PERCENTILE_CONT(p) WITHIN GROUP (ORDER BY col) : continuous percentile (interpolated)
-- PERCENTILE_DISC(p) WITHIN GROUP (ORDER BY col) : discrete percentile (actual value)
-- LISTAGG(col, sep) WITHIN GROUP (ORDER BY col)  : concatenate values into a string
-- COLLECT(column)           : collect values into a multiset
-- ARRAY_AGG(column)         : collect values into an array
--
-- ---------- MySQL / MariaDB ----------
-- GROUP_CONCAT(column SEPARATOR ',') : concatenate values of a group into a string
-- BIT_AND(column)           : bitwise AND of all values
-- BIT_OR(column)            : bitwise OR of all values
-- BIT_XOR(column)           : bitwise XOR of all values
-- JSON_ARRAYAGG(column)     : aggregate values into a JSON array
-- JSON_OBJECTAGG(key, val)  : aggregate key/value pairs into a JSON object
-- STD(column) / STDDEV(column) : standard deviation (population)
-- VARIANCE(column)          : population variance
--
-- ---------- PostgreSQL ----------
-- STRING_AGG(column, ',')   : concatenate values into a string
-- ARRAY_AGG(column)         : aggregate values into an array
-- BOOL_AND(condition)       : TRUE if all values are TRUE
-- BOOL_OR(condition)        : TRUE if at least one value is TRUE
-- BIT_AND / BIT_OR / BIT_XOR: bitwise aggregates
-- JSON_AGG(column) / JSONB_AGG(column)         : aggregate values into a JSON array
-- JSON_OBJECT_AGG(key, val) / JSONB_OBJECT_AGG : aggregate into a JSON object
-- XMLAGG(xml_column)        : concatenate XML values
-- MODE() WITHIN GROUP (ORDER BY col)           : most frequent value
-- RANK(args) WITHIN GROUP (ORDER BY col)       : hypothetical-set rank
-- DENSE_RANK(args) WITHIN GROUP (ORDER BY col) : hypothetical-set dense rank
-- PERCENT_RANK(args) WITHIN GROUP (ORDER BY col) : hypothetical-set percent rank
-- CUME_DIST(args) WITHIN GROUP (ORDER BY col)  : hypothetical-set cumulative distribution
-- RANGE_AGG / RANGE_INTERSECT_AGG              : aggregate range values
--
-- ---------- SQL Server ----------
-- STRING_AGG(column, ',')   : concatenate values into a string
-- COUNT_BIG(column)         : COUNT returning BIGINT
-- CHECKSUM_AGG(column)      : checksum of the values in a group
-- GROUPING(column)          : 1 if the column is aggregated in a GROUPING SETS/ROLLUP/CUBE row
-- GROUPING_ID(columns)      : bitmap of grouping levels
-- STDEV(column) / STDEVP(column) : sample / population standard deviation
-- VAR(column) / VARP(column)     : sample / population variance
-- APPROX_COUNT_DISTINCT(column)  : approximate distinct count
--
-- ---------- Oracle ----------
-- LISTAGG(column, ',') WITHIN GROUP (ORDER BY column) : string concatenation
-- MEDIAN(column)            : median value
-- STATS_MODE(column)        : most frequent value
-- FIRST / LAST (KEEP DENSE_RANK) : value from first/last row by ordering
-- APPROX_COUNT_DISTINCT(column)  : approximate distinct count
-- WM_CONCAT(column)         : (undocumented) string concatenation
-- COLLECT(column)           : collect into a nested table
-- XMLAGG(column)            : concatenate XML fragments
-- JSON_ARRAYAGG / JSON_OBJECTAGG : aggregate into JSON
--
-- ---------- SQLite ----------
-- GROUP_CONCAT(column, ',') : concatenate values into a string
-- TOTAL(column)             : like SUM but returns 0.0 instead of NULL, never overflows
--
-- ---------- Other (BigQuery / Snowflake / etc.) ----------
-- ANY_VALUE(column)         : returns an arbitrary value from the group
-- COUNTIF(condition)        : count rows where condition is TRUE (BigQuery)
-- COUNT_IF(condition)       : count rows where condition is TRUE (Snowflake)
-- LOGICAL_AND / LOGICAL_OR  : boolean aggregates (BigQuery)
-- APPROX_COUNT_DISTINCT(column) : approximate distinct count
-- APPROX_QUANTILES(column, n)   : approximate quantiles
-- APPROX_PERCENTILE(column, p)  : approximate percentile
-- MEDIAN(column)            : median (Snowflake, Redshift, etc.)
-- MODE(column)              : most frequent value (Snowflake, etc.)
-- SKEWNESS(column) / KURTOSIS(column) : distribution shape (Snowflake, etc.)
--
-- ---------- Notes ----------
-- * Aggregates ignore NULLs, except COUNT(*).
-- * Use GROUP BY to compute an aggregate per group; HAVING to filter groups.
-- * WHERE cannot contain aggregates; use HAVING instead.
-- * DISTINCT can be used inside most aggregates, e.g. SUM(DISTINCT col).
