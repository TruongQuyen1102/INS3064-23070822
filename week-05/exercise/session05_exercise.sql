-- ============================================================================
-- Name: Truong My Quyen
-- Student ID: 23070822
-- Assignment: Week 05 - In-Class Exercises A, B, and C
-- Date: 2026-12-20
-- Prerequisite: Run Week 04 Exercise B to create shop_db first.
-- ============================================================================

USE shop_db;

-- ----------------------------------------------------------------------------
-- Exercise A: Basic CRUD
-- ----------------------------------------------------------------------------

-- 1. INSERT 10 products across different categories
INSERT INTO products (category_id, product_name, price, stock_qty, is_active) VALUES
(1, 'iPhone 15 Pro', 1199.00, 18, 1),
(1, 'Xiaomi 14', 699.00, 22, 1),
(2, 'MacBook Air M3', 1299.00, 15, 1),
(2, 'ThinkPad X1 Carbon Pro', 1650.00, 8, 1),
(2, 'ASUS ZenBook 14', 950.00, 14, 1),
(3, 'Bose QuietComfort Ultra', 429.00, 16, 1),
(3, 'JBL Flip 6', 129.00, 40, 1),
(4, 'Anker PowerCore 20000', 49.99, 65, 1),
(4, 'Logitech MX Master 3S', 99.00, 35, 1),
(4, 'Old VGA Adapter', 12.00, 0, 0);

-- 2. SELECT products with price > 500
SELECT product_id, product_name, price, stock_qty
FROM products
WHERE price > 500;

-- 3. SELECT products with price BETWEEN 100 and 1000
SELECT product_id, product_name, price
FROM products
WHERE price BETWEEN 100 AND 1000;

-- 4. SELECT products matching LIKE '%Pro%'
SELECT product_id, product_name, price
FROM products
WHERE product_name LIKE '%Pro%';

-- 5. SELECT products in categories 1 or 4 using IN
SELECT product_id, category_id, product_name, price
FROM products
WHERE category_id IN (1, 4);

-- 6. UPDATE price and stock of iPhone 15
UPDATE products
SET price = 949.00, stock_qty = 30
WHERE product_name = 'iPhone 15';

-- 7. DELETE inactive products
DELETE FROM products
WHERE is_active = 0;

-- 8. Final SELECT to verify remaining products
SELECT product_id, category_id, product_name, price, stock_qty, is_active
FROM products
ORDER BY product_id ASC;

-- ----------------------------------------------------------------------------
-- Exercise B: Advanced Queries
-- ----------------------------------------------------------------------------

-- 1. Sort products from highest price to lowest
SELECT product_id, product_name, price
FROM products
ORDER BY price DESC;

-- 2. Top 5 most expensive products (LIMIT 5)
SELECT product_id, product_name, price
FROM products
ORDER BY price DESC
LIMIT 5;

-- 3. Pagination: Page 2 with 3 items per page (LIMIT 3 OFFSET 3)
SELECT product_id, product_name, price
FROM products
ORDER BY product_id ASC
LIMIT 3 OFFSET 3;

-- 4. Partial name search with LIKE
SELECT product_id, product_name, price
FROM products
WHERE product_name LIKE '%MacBook%';

-- 5. Count products per category using GROUP BY
SELECT c.category_name, COUNT(p.product_id) AS product_count
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;

-- 6. Aggregate statistics: AVG, MIN, MAX price
SELECT
    ROUND(AVG(price), 2) AS avg_price,
    MIN(price) AS min_price,
    MAX(price) AS max_price
FROM products;

-- 7. Total inventory value per category
SELECT
    category_id,
    SUM(price * stock_qty) AS total_inventory_value
FROM products
GROUP BY category_id;

-- 8. Filter groups with HAVING (categories with > 2 products)
SELECT
    category_id,
    COUNT(*) AS product_count,
    ROUND(AVG(price), 2) AS avg_price
FROM products
GROUP BY category_id
HAVING COUNT(*) > 2;

-- ----------------------------------------------------------------------------
-- Exercise C: Business Reporting (Bonus)
-- ----------------------------------------------------------------------------

-- Report 1: Overall total inventory value
SELECT
    COUNT(*) AS total_products,
    SUM(stock_qty) AS total_units,
    ROUND(SUM(price * stock_qty), 2) AS total_inventory_value
FROM products;

-- Report 2: Stock status labels using CASE
SELECT
    product_id,
    product_name,
    stock_qty,
    CASE
        WHEN stock_qty = 0 THEN 'Out of Stock'
        WHEN stock_qty < 15 THEN 'Low Stock'
        WHEN stock_qty <= 40 THEN 'In Stock'
        ELSE 'High Stock'
    END AS stock_status
FROM products
ORDER BY stock_qty ASC;

-- Report 3: Rank products within each category by price (using session variables)
SET @rank := 0;
SET @prev_cat := 0;

SELECT
    category_id,
    product_name,
    price,
    @rank := IF(@prev_cat = category_id, @rank + 1, 1) AS price_rank,
    @prev_cat := category_id AS current_cat
FROM products
ORDER BY category_id ASC, price DESC;

-- Report 4: Group products into price ranges using CASE
SELECT
    CASE
        WHEN price < 100 THEN 'Budget (< $100)'
        WHEN price BETWEEN 100 AND 500 THEN 'Mid-range ($100 - $500)'
        WHEN price BETWEEN 500.01 AND 1200 THEN 'Premium ($500 - $1200)'
        ELSE 'Flagship (> $1200)'
    END AS price_tier,
    COUNT(*) AS product_count,
    ROUND(AVG(price), 2) AS avg_price
FROM products
GROUP BY price_tier
ORDER BY avg_price ASC;

-- Report 5: Admin dashboard summary per category
SELECT
    c.category_name,
    COUNT(p.product_id) AS product_count,
    COALESCE(SUM(p.stock_qty), 0) AS total_stock,
    ROUND(COALESCE(AVG(p.price), 0), 2) AS avg_price,
    ROUND(COALESCE(SUM(p.price * p.stock_qty), 0), 2) AS category_inventory_value
FROM categories c
LEFT JOIN products p ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY category_inventory_value DESC;

-- Report 6: Top 3 products by total inventory value
SELECT
    product_id,
    product_name,
    price,
    stock_qty,
    ROUND(price * stock_qty, 2) AS inventory_value
FROM products
ORDER BY inventory_value DESC
LIMIT 3;
