CREATE DATABASE ecommerce_db;
USE ecommerce_db;

CREATE TABLE users (
 user_id INT PRIMARY KEY AUTO_INCREMENT,
 user_name VARCHAR(100),
 email VARCHAR(100) UNIQUE
);

describe users;

INSERT INTO users (user_name, email) VALUES
('Ankit Vishwakarma', 'ankit@gmail.com'),
('Rahul Sharma', 'rahul@gmail.com'),
('Priya Singh', 'priya@gmail.com'),
('Amit Kumar', 'amit@gmail.com'),
('Neha Verma', 'neha@gmail.com'),
('Rohit Gupta', 'rohit@gmail.com'),
('Sneha Patel', 'sneha@gmail.com'),
('Vikas Yadav', 'vikas@gmail.com'),
('Pooja Mishra', 'pooja@gmail.com'),
('Arjun Mehta', 'arjun@gmail.com');

select * from users;

CREATE TABLE categories (
 cat_id INT PRIMARY KEY AUTO_INCREMENT,
 cat_name VARCHAR(100)
);

INSERT INTO categories (cat_name) VALUES
('Electronics'),
('Clothing'),
('Books'),
('Home & Kitchen'),
('Sports'),
('Beauty'),
('Toys'),
('Furniture'),
('Groceries'),
('Automobiles');

select * from categories;

CREATE TABLE products (
 product_id INT PRIMARY KEY AUTO_INCREMENT,
 pro_name VARCHAR(100),
 cat_id INT,
 price DECIMAL(10,2),
 stock INT,
 FOREIGN KEY (cat_id) REFERENCES categories(cat_id)
);

INSERT INTO products (pro_name, cat_id, price, stock) VALUES
('Laptop', 1, 65000.00, 15),
('Smartphone', 1, 25000.00, 40),
('T-Shirt', 2, 799.00, 100),
('Jeans', 2, 1499.00, 60),
('Python Book', 3, 599.00, 35),
('Mixer Grinder', 4, 3499.00, 20),
('Cricket Bat', 5, 1999.00, 25),
('Face Wash', 6, 299.00, 80),
('Toy Car', 7, 499.00, 50),
('Office Chair', 8, 5499.00, 12),
('Rice (10kg)', 9, 899.00, 70),
('Car Vacuum Cleaner', 10, 2499.00, 18);

select * from products;

CREATE TABLE orders (
 order_id INT PRIMARY KEY AUTO_INCREMENT,
 user_id INT,
 order_date DATE,
 order_status VARCHAR(20),
 FOREIGN KEY (user_id) REFERENCES users(user_id)
);

INSERT INTO orders (user_id, order_date, order_status) VALUES
(1, '2026-07-01', 'Delivered'),
(2, '2026-07-02', 'Pending'),
(3, '2026-07-03', 'Shipped'),
(4, '2026-07-04', 'Cancelled'),
(5, '2026-07-05', 'Delivered'),
(6, '2026-07-06', 'Pending'),
(7, '2026-07-07', 'Delivered'),
(8, '2026-07-08', 'Shipped'),
(9, '2026-07-09', 'Delivered'),
(10, '2026-07-10', 'Pending');

select * from orders;

CREATE TABLE order_items (
 order_item_id INT PRIMARY KEY AUTO_INCREMENT,
 order_id INT,
 product_id INT,
 quantity INT,
 FOREIGN KEY (order_id) REFERENCES orders(order_id),
 FOREIGN KEY (product_id) REFERENCES products(product_id)
);


INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 5, 2),
(2, 3, 3),
(2, 8, 1),
(3, 2, 1),
(3, 7, 2),
(4, 4, 2),
(5, 6, 1),
(5, 9, 4),
(6, 10, 1),
(7, 11, 2),
(7, 12, 1),
(8, 2, 2),
(8, 5, 1),
(9, 1, 1),
(9, 3, 2),
(10, 8, 3);

select * from order_items;

CREATE TABLE payments (
 payment_id INT PRIMARY KEY AUTO_INCREMENT,
 order_id INT,
 amount DECIMAL(10,2),
 payment_status VARCHAR(20),
 FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO payments (order_id, amount, payment_status) VALUES
(1, 66198.00, 'Paid'),
(2, 2696.00, 'Paid'),
(3, 28998.00, 'Paid'),
(4, 2998.00, 'Failed'),
(5, 5095.00, 'Paid'),
(6, 5499.00, 'Pending'),
(7, 4297.00, 'Paid'),
(8, 50598.00, 'Paid'),
(9, 66598.00, 'Paid'),
(10, 897.00, 'Pending');
select * from payments;

## Questions
## Basic
## 1. List all products
select * from products;

## 2. Show products with stock < 20
select * from products where stock <20;

## Intermediate
## 3. Show order details with product names
SELECT 
    o.order_id,
    o.order_date,
    p.pro_name,
    oi.quantity
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id;

## 4. Calculate total order value 
SELECT 
    o.order_id,
    SUM(p.price * oi.quantity) AS total_order_value
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY o.order_id;

## Advanced
## 5. Find best-selling product
SELECT 
    p.product_id,
    p.pro_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM products p
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.pro_name
ORDER BY total_quantity_sold DESC
LIMIT 1;

## 6. Find category-wise revenue
SELECT 
    cat_name,
    SUM(p.price * oi.quantity) AS total_revenue
FROM categories c
JOIN products p
ON c.cat_id = p.cat_id
JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY cat_name
ORDER BY total_revenue DESC;

## 7. Identify inactive users 
SELECT
    u.user_id,
    u.user_name,
    u.email
FROM users u
LEFT JOIN orders o
ON u.user_id = o.user_id
WHERE o.order_id IS NULL;

