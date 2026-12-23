
CREATE DATABASE IF NOT EXISTS week3_business_analysis;
USE week3_business_analysis;

CREATE TABLE customers (
 customer_id INT PRIMARY KEY,
 customer_name VARCHAR(100),
 city VARCHAR(50),
 signup_date DATE
);

CREATE TABLE products (
 product_id INT PRIMARY KEY,
 product_name VARCHAR(100),
 category VARCHAR(50),
 unit_price DECIMAL(10,2)
);

CREATE TABLE orders (
 order_id INT PRIMARY KEY,
 customer_id INT,
 order_date DATE,
 order_status VARCHAR(20),
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
 order_item_id INT PRIMARY KEY,
 order_id INT,
 product_id INT,
 quantity INT,
 unit_price DECIMAL(10,2),
 FOREIGN KEY (order_id) REFERENCES orders(order_id),
 FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1,'Aarav','Delhi','2025-01-10'),
(2,'Diya','Noida','2025-01-15'),
(3,'Kabir','Ghaziabad','2025-02-02'),
(4,'Meera','Delhi','2025-02-18'),
(5,'Ishaan','Gurugram','2025-03-05');

INSERT INTO products VALUES
(101,'Mouse','Accessories',599),
(102,'Keyboard','Accessories',999),
(103,'USB Hub','Accessories',1499),
(104,'Laptop Stand','Office',1299),
(105,'Notebook','Stationery',249);

INSERT INTO orders VALUES
(1001,1,'2025-04-02','Delivered'),
(1002,2,'2025-04-04','Delivered'),
(1003,3,'2025-04-07','Delivered'),
(1004,1,'2025-04-12','Delivered'),
(1005,4,'2025-04-15','Cancelled');

INSERT INTO order_items VALUES
(1,1001,101,2,599),
(2,1001,105,3,249),
(3,1002,102,1,999),
(4,1002,103,1,1499),
(5,1003,103,1,1499),
(6,1004,104,1,1299),
(7,1005,102,2,999);

-- SELECT
SELECT * FROM customers;

-- WHERE
SELECT * FROM products
WHERE unit_price > 900;

-- ORDER BY
SELECT * FROM products
ORDER BY unit_price DESC;

-- GROUP BY
SELECT city, COUNT(*) AS total_customers
FROM customers
GROUP BY city;

-- Aggregate functions
SELECT
SUM(quantity * unit_price) AS total_sales,
AVG(unit_price) AS average_price,
MIN(unit_price) AS minimum_price,
MAX(unit_price) AS maximum_price,
COUNT(*) AS total_items
FROM order_items;

-- JOIN
SELECT c.customer_name, o.order_id, o.order_date
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- Product-wise revenue from delivered orders
SELECT p.product_name,
SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- City-wise delivered revenue
SELECT c.city,
SUM(oi.quantity * oi.unit_price) AS revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.city
ORDER BY revenue DESC;
