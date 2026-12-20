-- ============================================================================
-- Name: Truong My Quyen
-- Student ID: 23070822
-- Assignment: Week 07 - In-Class Exercises A, B, and C
-- Date: 2026-12-20
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Setup: shop_db with sample data
-- ----------------------------------------------------------------------------
DROP DATABASE IF EXISTS shop_db;
CREATE DATABASE shop_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE shop_db;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    slug VARCHAR(50) UNIQUE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status ENUM('pending', 'shipped', 'delivered', 'cancelled') DEFAULT 'pending',
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    unit_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
) ENGINE=InnoDB;

INSERT INTO customers (full_name, email, city) VALUES
('An Nguyen', 'an@gmail.com', 'Hanoi'),
('Binh Tran', 'binh@gmail.com', 'Hanoi'),
('Chi Le', 'chi@gmail.com', 'HCMC'),
('Dung Pham', 'dung@gmail.com', 'Da Nang'),
('Emi Hoang', 'emi@gmail.com', 'HCMC'),
('Giang Vo', 'giang@gmail.com', 'Hue');

INSERT INTO categories (name, slug) VALUES
('Electronics', 'electronics'),
('Clothing', 'clothing'),
('Books', 'books'),
('Sports', 'sports'),
('Toys', 'toys');

INSERT INTO products (category_id, name, price, stock) VALUES
(1, 'Laptop', 1200.00, 15),
(1, 'Smartphone', 800.00, 30),
(1, 'Headphones', 50.00, 100),
(2, 'T-Shirt', 15.00, 200),
(2, 'Jeans', 40.00, 80),
(2, 'Jacket', 85.00, 40),
(3, 'PHP Programming', 35.00, 50),
(3, 'MySQL Cookbook', 45.00, 30),
(4, 'Football', 25.00, 60),
(4, 'Tennis Racket', 95.00, 20);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2024-09-15', 'delivered'),
(1, '2024-10-01', 'delivered'),
(2, '2024-09-20', 'shipped'),
(2, '2024-11-05', 'delivered'),
(3, '2024-10-10', 'delivered'),
(3, '2024-10-25', 'pending'),
(4, '2024-11-01', 'cancelled'),
(5, '2024-11-10', 'delivered'),
(5, '2024-11-15', 'shipped'),
(5, '2024-12-01', 'pending');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 1200.00),
(1, 3, 2, 50.00),
(2, 2, 1, 800.00),
(2, 7, 1, 35.00),
(3, 4, 3, 15.00),
(3, 8, 1, 45.00),
(4, 9, 2, 25.00),
(5, 1, 1, 1200.00),
(5, 5, 2, 40.00),
(6, 6, 1, 85.00),
(7, 9, 1, 25.00),
(8, 2, 1, 800.00),
(8, 10, 1, 95.00),
(9, 7, 2, 35.00),
(10, 3, 1, 50.00),
(10, 4, 5, 15.00);

-- ----------------------------------------------------------------------------
-- Exercise A: JOIN Queries
-- ----------------------------------------------------------------------------

-- Query 1: Orders with customer info (INNER JOIN)
SELECT
    o.id AS order_id,
    o.order_date,
    o.status,
    c.full_name,
    c.city
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
ORDER BY o.id ASC;

-- Query 2: Products with category name (LEFT JOIN)
SELECT
    p.name AS product_name,
    p.price,
    cat.name AS category_name
FROM products p
LEFT JOIN categories cat ON p.category_id = cat.id
ORDER BY p.id ASC;

-- Query 3: Categories with no products (LEFT JOIN + IS NULL)
SELECT
    cat.id AS category_id,
    cat.name AS category_name
FROM categories cat
LEFT JOIN products p ON cat.id = p.category_id
WHERE p.id IS NULL;

-- Query 4: Order line items with product and category
SELECT
    oi.order_id,
    p.name AS product_name,
    cat.name AS category_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS line_total
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.id
LEFT JOIN categories cat ON p.category_id = cat.id
ORDER BY oi.order_id ASC, oi.id ASC;

-- Query 5: Customers and their order count (LEFT JOIN)
SELECT
    c.full_name,
    COUNT(o.id) AS order_count
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.id, c.full_name
ORDER BY c.id ASC;

-- Query 6: Products never ordered (LEFT JOIN + IS NULL)
SELECT
    p.id AS product_id,
    p.name AS product_name,
    p.price
FROM products p
LEFT JOIN order_items oi ON p.id = oi.product_id
WHERE oi.id IS NULL;

-- ----------------------------------------------------------------------------
-- Exercise B: Reporting with Aggregate Functions
-- ----------------------------------------------------------------------------

-- Query 1: Revenue by category (all orders)
SELECT
    cat.name AS category_name,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_revenue
FROM categories cat
LEFT JOIN products p ON cat.id = p.category_id
LEFT JOIN order_items oi ON p.id = oi.product_id
GROUP BY cat.id, cat.name
ORDER BY total_revenue DESC;

-- Query 2: Top 5 customers by total spending
SELECT
    c.full_name,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_spent,
    COUNT(DISTINCT o.id) AS order_count
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
LEFT JOIN order_items oi ON o.id = oi.order_id
GROUP BY c.id, c.full_name
ORDER BY total_spent DESC
LIMIT 5;

-- Query 3: Average order value per customer (derived table)
SELECT
    ot.full_name,
    COUNT(ot.order_id) AS num_orders,
    ROUND(AVG(ot.order_total), 2) AS avg_order_value
FROM (
    SELECT
        o.id AS order_id,
        c.id AS customer_id,
        c.full_name,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    INNER JOIN customers c ON o.customer_id = c.id
    INNER JOIN order_items oi ON o.id = oi.order_id
    GROUP BY o.id, c.id, c.full_name
) AS ot
GROUP BY ot.customer_id, ot.full_name
ORDER BY avg_order_value DESC;

-- Query 4: Monthly revenue report
SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS month,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
FROM orders o
INNER JOIN order_items oi ON o.id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY month ASC;

-- Query 5: Categories with average product price > $50
SELECT
    cat.name AS category_name,
    ROUND(AVG(p.price), 2) AS avg_price,
    COUNT(p.id) AS product_count
FROM categories cat
INNER JOIN products p ON cat.id = p.category_id
GROUP BY cat.id, cat.name
HAVING AVG(p.price) > 50;

-- ----------------------------------------------------------------------------
-- Exercise C: Complex Queries (Bonus)
-- ----------------------------------------------------------------------------

-- Query 1: Month-over-month revenue growth using CTE and LAG()
WITH monthly_revenue_cte AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS month,
        SUM(oi.quantity * oi.unit_price) AS monthly_revenue
    FROM orders o
    INNER JOIN order_items oi ON o.id = oi.order_id
    GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
)
SELECT
    month,
    monthly_revenue,
    LAG(monthly_revenue) OVER (ORDER BY month) AS prev_month_revenue,
    ROUND(
        (monthly_revenue - LAG(monthly_revenue) OVER (ORDER BY month))
        / LAG(monthly_revenue) OVER (ORDER BY month) * 100,
        1
    ) AS growth_pct
FROM monthly_revenue_cte
ORDER BY month ASC;

-- Query 2: Customers who bought from EVERY category (including all order statuses)
-- Note: Returns empty if no customer has purchased from 'Toys' (which has 0 products).
SELECT
    c.id AS customer_id,
    c.full_name
FROM customers c
INNER JOIN orders o ON c.id = o.customer_id
INNER JOIN order_items oi ON o.id = oi.order_id
INNER JOIN products p ON oi.product_id = p.id
GROUP BY c.id, c.full_name
HAVING COUNT(DISTINCT p.category_id) = (SELECT COUNT(*) FROM categories);
