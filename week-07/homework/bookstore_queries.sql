-- ============================================================================
-- Name: Truong My Quyen
-- Student ID: 23070822
-- Assignment: Week 07 - Homework 07: Advanced SQL Queries (Bookstore DB)
-- Date: 2026-12-20
-- Prerequisite: Run Week 06 Homework bookstore_db.sql first.
-- ============================================================================

USE bookstore_db;

-- Query 1: Books with Authors
-- Lists every book along with its ISBN and author name; co-authored books appear once per author.
SELECT
    b.title AS book_title,
    b.isbn,
    a.full_name AS author_name
FROM books b
INNER JOIN book_authors ba ON b.id = ba.book_id
INNER JOIN authors a ON ba.author_id = a.id
ORDER BY b.title ASC, a.full_name ASC;
/*
 * +-----------------------------------------+---------------+-------------------+
 * | book_title                              | isbn          | author_name       |
 * +-----------------------------------------+---------------+-------------------+
 * | Clean Architecture                      | 9780134494166 | Robert C. Martin  |
 * | Clean Code                              | 9780132350884 | Robert C. Martin  |
 * | Designing Data-Intensive Applications   | 9781449373320 | Martin Kleppmann  |
 * | HTML and CSS: Design and Build Websites | 9781118008188 | Jon Duckett       |
 * | Learning PHP, MySQL & JavaScript        | 9781492093824 | Luke Welling      |
 * | PHP and MySQL Web Development           | 9780321833891 | Laura Thomson     |
 * | PHP and MySQL Web Development           | 9780321833891 | Luke Welling      |
 * | Python Crash Course                     | 9781718502703 | Eric Matthes      |
 * | SQL in Action                           | 9781617299999 | Martin Kleppmann  |
 * +-----------------------------------------+---------------+-------------------+
 * (9 rows)
 */

-- Query 2: Order Details
-- Lists all order line items with customer name, order date, book title, quantity, and line total, newest orders first.
SELECT
    o.id AS order_id,
    c.full_name AS customer_name,
    o.order_date,
    b.title AS book_title,
    oi.quantity,
    (oi.quantity * oi.unit_price) AS line_total
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN order_items oi ON o.id = oi.order_id
INNER JOIN books b ON oi.book_id = b.id
ORDER BY o.order_date DESC, o.id ASC;
/*
 * +----------+----------------+---------------------+-----------------------------------------+----------+------------+
 * | order_id | customer_name  | order_date          | book_title                              | quantity | line_total |
 * +----------+----------------+---------------------+-----------------------------------------+----------+------------+
 * |        7 | Nguyen Van An  | 2026-12-03 18:00:00 | Python Crash Course                     |        2 |      70.00 |
 * |        6 | Pham Minh Dung | 2026-11-12 15:10:00 | PHP and MySQL Web Development           |        1 |      45.00 |
 * |        6 | Pham Minh Dung | 2026-11-12 15:10:00 | Designing Data-Intensive Applications   |        1 |      48.00 |
 * |        5 | Le Hoang Cuong | 2026-10-05 11:20:00 | Designing Data-Intensive Applications   |        1 |      48.00 |
 * |        5 | Le Hoang Cuong | 2026-10-05 11:20:00 | HTML and CSS: Design and Build Websites |        1 |      29.00 |
 * ...
 * +----------+----------------+---------------------+-----------------------------------------+----------+------------+
 * (12 rows)
 */

-- Query 3: Books with Publisher and Categories
-- Lists each book's title, publisher name, and all assigned category names across 4 joined tables.
SELECT
    b.title AS book_title,
    p.name AS publisher_name,
    GROUP_CONCAT(cat.name ORDER BY cat.name SEPARATOR ', ') AS categories
FROM books b
INNER JOIN publishers p ON b.publisher_id = p.id
INNER JOIN book_categories bc ON b.id = bc.book_id
INNER JOIN categories cat ON bc.category_id = cat.id
GROUP BY b.id, b.title, p.name
ORDER BY b.title ASC;
/*
 * +-----------------------------------------+----------------------+------------------------------------------------+
 * | book_title                              | publisher_name       | categories                                     |
 * +-----------------------------------------+----------------------+------------------------------------------------+
 * | Clean Architecture                      | O'Reilly Media       | Software Engineering                           |
 * | Clean Code                              | Pearson Education    | Software Engineering                           |
 * | Designing Data-Intensive Applications   | O'Reilly Media       | Databases, Software Engineering                |
 * | HTML and CSS: Design and Build Websites | Pearson Education    | Web Development                                |
 * | Learning PHP, MySQL & JavaScript        | O'Reilly Media       | Databases, Web Development                     |
 * | PHP and MySQL Web Development           | Pearson Education    | Databases, Programming Languages, Web Dev...   |
 * | Python Crash Course                     | No Starch Press      | Programming Languages                          |
 * | SQL in Action                           | Manning Publications | Databases                                      |
 * +-----------------------------------------+----------------------+------------------------------------------------+
 * (8 rows)
 */

-- Query 4: Sales by Book
-- Shows total quantity sold and total revenue per book, ordered from highest revenue to lowest.
SELECT
    b.title AS book_title,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_revenue
FROM books b
LEFT JOIN order_items oi ON b.id = oi.book_id
GROUP BY b.id, b.title
ORDER BY total_revenue DESC, b.title ASC;
/*
 * +-----------------------------------------+---------------------+---------------+
 * | book_title                              | total_quantity_sold | total_revenue |
 * +-----------------------------------------+---------------------+---------------+
 * | Designing Data-Intensive Applications   |                   3 |        144.00 |
 * | Python Crash Course                     |                   4 |        140.00 |
 * | PHP and MySQL Web Development           |                   2 |         90.00 |
 * | Clean Architecture                      |                   2 |         88.00 |
 * | Clean Code                              |                   2 |         84.00 |
 * | Learning PHP, MySQL & JavaScript        |                   1 |         50.00 |
 * | SQL in Action                           |                   1 |         38.00 |
 * | HTML and CSS: Design and Build Websites |                   1 |         29.00 |
 * +-----------------------------------------+---------------------+---------------+
 * (8 rows)
 */

-- Query 5: Customer Order Summary
-- Shows each customer's order count and total spending, including customers with zero orders.
SELECT
    c.full_name AS customer_name,
    COUNT(DISTINCT o.id) AS total_orders,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_spent
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
LEFT JOIN order_items oi ON o.id = oi.order_id
GROUP BY c.id, c.full_name
ORDER BY total_spent DESC, c.full_name ASC;
/*
 * +----------------+--------------+-------------+
 * | customer_name  | total_orders | total_spent |
 * +----------------+--------------+-------------+
 * | Nguyen Van An  |            3 |      285.00 |
 * | Tran Thi Bich  |            2 |      208.00 |
 * | Pham Minh Dung |            1 |       93.00 |
 * | Le Hoang Cuong |            1 |       77.00 |
 * | Hoang Thu Ha   |            0 |        0.00 |
 * +----------------+--------------+-------------+
 * (5 rows)
 */

-- Query 6: Books Above Average Price
-- Uses a scalar subquery to find books priced higher than the catalog average.
SELECT
    title AS book_title,
    price
FROM books
WHERE price > (SELECT AVG(price) FROM books)
ORDER BY price DESC;
/*
 * +---------------------------------------+-------+
 * | book_title                            | price |
 * +---------------------------------------+-------+
 * | Learning PHP, MySQL & JavaScript      | 50.00 |
 * | Designing Data-Intensive Applications | 48.00 |
 * | PHP and MySQL Web Development         | 45.00 |
 * | Clean Architecture                    | 44.00 |
 * | Clean Code                            | 42.00 |
 * +---------------------------------------+-------+
 * (5 rows)
 */

-- Query 7: Best-Selling Author
-- Finds the author(s) with the highest total book quantity sold using a subquery (no LIMIT) to handle ties.
SELECT
    a.full_name AS author_name,
    SUM(oi.quantity) AS total_quantity_sold
FROM authors a
INNER JOIN book_authors ba ON a.id = ba.author_id
INNER JOIN order_items oi ON ba.book_id = oi.book_id
GROUP BY a.id, a.full_name
HAVING SUM(oi.quantity) = (
    SELECT MAX(author_sales.qty)
    FROM (
        SELECT SUM(oi2.quantity) AS qty
        FROM book_authors ba2
        INNER JOIN order_items oi2 ON ba2.book_id = oi2.book_id
        GROUP BY ba2.author_id
    ) AS author_sales
);
/*
 * +------------------+---------------------+
 * | author_name      | total_quantity_sold |
 * +------------------+---------------------+
 * | Eric Matthes     |                   4 |
 * | Martin Kleppmann |                   4 |
 * | Robert C. Martin |                   4 |
 * +------------------+---------------------+
 * (3 rows)
 */

-- Query 8: Prolific Reviewers
-- Finds customers who have written more than 2 reviews with a rating of 3 or higher.
SELECT
    c.full_name AS customer_name,
    COUNT(r.id) AS high_rating_reviews
FROM customers c
INNER JOIN reviews r ON c.id = r.customer_id
WHERE r.rating >= 3
GROUP BY c.id, c.full_name
HAVING COUNT(r.id) > 2
ORDER BY high_rating_reviews DESC;
/*
 * +---------------+---------------------+
 * | customer_name | high_rating_reviews |
 * +---------------+---------------------+
 * | Nguyen Van An |                   4 |
 * | Tran Thi Bich |                   3 |
 * +---------------+---------------------+
 * (2 rows)
 */

-- Query 9: Create and Query Book Sales Summary View
-- Creates v_book_sales_summary combining sales metrics and review statistics per book.
CREATE OR REPLACE VIEW v_book_sales_summary AS
SELECT
    b.title AS book_title,
    b.isbn,
    p.name AS publisher_name,
    COALESCE(sales.total_quantity_sold, 0) AS total_quantity_sold,
    COALESCE(sales.total_revenue, 0.00) AS total_revenue,
    ROUND(rev.avg_rating, 2) AS avg_review_rating,
    COALESCE(rev.review_count, 0) AS review_count
FROM books b
INNER JOIN publishers p ON b.publisher_id = p.id
LEFT JOIN (
    SELECT
        book_id,
        SUM(quantity) AS total_quantity_sold,
        SUM(quantity * unit_price) AS total_revenue
    FROM order_items
    GROUP BY book_id
) AS sales ON b.id = sales.book_id
LEFT JOIN (
    SELECT
        book_id,
        AVG(rating) AS avg_rating,
        COUNT(*) AS review_count
    FROM reviews
    GROUP BY book_id
) AS rev ON b.id = rev.book_id;

SELECT
    book_title,
    isbn,
    publisher_name,
    total_quantity_sold,
    total_revenue,
    avg_review_rating,
    review_count
FROM v_book_sales_summary
ORDER BY total_revenue DESC, book_title ASC;
/*
 * +-----------------------------------------+---------------+----------------------+---------------------+---------------+-------------------+--------------+
 * | book_title                              | isbn          | publisher_name       | total_quantity_sold | total_revenue | avg_review_rating | review_count |
 * +-----------------------------------------+---------------+----------------------+---------------------+---------------+-------------------+--------------+
 * | Designing Data-Intensive Applications   | 9781449373320 | O'Reilly Media       |                   3 |        144.00 |              5.00 |            2 |
 * | Python Crash Course                     | 9781718502703 | No Starch Press      |                   4 |        140.00 |              5.00 |            1 |
 * | PHP and MySQL Web Development           | 9780321833891 | Pearson Education    |                   2 |         90.00 |              3.50 |            2 |
 * | Clean Architecture                      | 9780134494166 | O'Reilly Media       |                   2 |         88.00 |              5.00 |            1 |
 * | Clean Code                              | 9780132350884 | Pearson Education    |                   2 |         84.00 |              3.50 |            2 |
 * | Learning PHP, MySQL & JavaScript        | 9781492093824 | O'Reilly Media       |                   1 |         50.00 |              4.00 |            1 |
 * | SQL in Action                           | 9781617299999 | Manning Publications |                   1 |         38.00 |              4.00 |            1 |
 * | HTML and CSS: Design and Build Websites | 9781118008188 | Pearson Education    |                   1 |         29.00 |              4.00 |            1 |
 * +-----------------------------------------+---------------+----------------------+---------------------+---------------+-------------------+--------------+
 * (8 rows)
 */

-- Query 10: Monthly Revenue Report (Current Year)
-- Displays all 12 months of the current year with order count, items sold, and revenue (including zero-revenue months).
WITH months AS (
    SELECT 1 AS month_num, 'January' AS month_name
    UNION ALL SELECT 2, 'February'
    UNION ALL SELECT 3, 'March'
    UNION ALL SELECT 4, 'April'
    UNION ALL SELECT 5, 'May'
    UNION ALL SELECT 6, 'June'
    UNION ALL SELECT 7, 'July'
    UNION ALL SELECT 8, 'August'
    UNION ALL SELECT 9, 'September'
    UNION ALL SELECT 10, 'October'
    UNION ALL SELECT 11, 'November'
    UNION ALL SELECT 12, 'December'
)
SELECT
    m.month_num,
    m.month_name,
    COUNT(DISTINCT o.id) AS total_orders,
    COALESCE(SUM(oi.quantity), 0) AS total_items_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_revenue
FROM months m
LEFT JOIN orders o
    ON MONTH(o.order_date) = m.month_num
    AND YEAR(o.order_date) = YEAR(CURDATE())
LEFT JOIN order_items oi
    ON o.id = oi.order_id
GROUP BY m.month_num, m.month_name
ORDER BY m.month_num ASC;
/*
 * +-----------+------------+--------------+------------------+---------------+
 * | month_num | month_name | total_orders | total_items_sold | total_revenue |
 * +-----------+------------+--------------+------------------+---------------+
 * |         1 | January    |            0 |                0 |          0.00 |
 * |         2 | February   |            1 |                3 |        132.00 |
 * |         3 | March      |            1 |                3 |        120.00 |
 * |         4 | April      |            0 |                0 |          0.00 |
 * |         5 | May        |            1 |                2 |         83.00 |
 * |         6 | June       |            0 |                0 |          0.00 |
 * |         7 | July       |            0 |                0 |          0.00 |
 * |         8 | August     |            1 |                2 |         88.00 |
 * |         9 | September  |            0 |                0 |          0.00 |
 * |        10 | October    |            1 |                2 |         77.00 |
 * |        11 | November   |            1 |                2 |         93.00 |
 * |        12 | December   |            1 |                2 |         70.00 |
 * +-----------+------------+--------------+------------------+---------------+
 * (12 rows)
 */
