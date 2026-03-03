-- Remove database if already exists
DROP DATABASE IF EXISTS ecommerce;

-- Create database
CREATE DATABASE ecommerce;
USE ecommerce;

-- Create customers table
CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    address VARCHAR(255)
);

-- Create products table
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    price DECIMAL(10,2),
    description VARCHAR(255)
);

-- Create orders table
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- Insert sample customers
INSERT INTO customers (name, email, address) VALUES
('Rahul Kumar', 'rahul@gmail.com', 'Kochi'),
('Anjali Nair', 'anjali@gmail.com', 'Trivandrum'),
('Arjun Das', 'arjun@gmail.com', 'Calicut');

-- Insert sample products
INSERT INTO products (name, price, description) VALUES
('Product A', 30.00, 'Basic item'),
('Product B', 55.00, 'Premium item'),
('Product C', 40.00, 'Special edition'),
('Product D', 120.00, 'Luxury item');

-- Insert sample orders
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, CURDATE() - INTERVAL 10 DAY, 85.00),
(2, CURDATE() - INTERVAL 5 DAY, 120.00),
(1, CURDATE() - INTERVAL 40 DAY, 45.00),
(3, CURDATE() - INTERVAL 2 DAY, 200.00);

-- Normalize database by creating order_items table
CREATE TABLE order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Insert sample order items
INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 2),
(3, 1, 1),
(4, 4, 1);

------------------------------------------------------------
-- QUERIES
------------------------------------------------------------

-- 1. Customers who placed an order in the last 30 days
SELECT DISTINCT c.*
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.order_date >= CURDATE() - INTERVAL 30 DAY;

-- 2. Total amount spent by each customer
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.name;

-- 3. Update price of Product C to 45.00
UPDATE products
SET price = 45.00
WHERE id = 3;

-- 4. Add discount column to products table
ALTER TABLE products
ADD discount DECIMAL(5,2);

-- 5. Top 3 highest priced products
SELECT name, price
FROM products
ORDER BY price DESC
LIMIT 3;

-- 6. Customers who ordered Product A
SELECT DISTINCT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
WHERE p.name = 'Product A';

-- 7. Customer name and order date for each order
SELECT c.name, o.order_date
FROM customers c
JOIN orders o ON c.id = o.customer_id;

-- 8. Orders with total amount greater than 150
SELECT *
FROM orders
WHERE total_amount > 150.00;

-- 9. Average total of all orders
SELECT AVG(total_amount) AS average_order_value
FROM orders;