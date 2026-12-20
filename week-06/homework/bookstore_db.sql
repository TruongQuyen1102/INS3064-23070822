-- ============================================================================
-- Name: Truong My Quyen
-- Student ID: 23070822
-- Assignment: Week 06 - Homework 06: Online Bookstore Database (3NF)
-- Date: 2026-12-20
-- ============================================================================

/*
 * 3NF Normalization Explanation:
 * 1. First Normal Form (1NF):
 *    All columns store atomic values. Multi-valued attributes such as a book's
 *    authors or categories are separated into dedicated tables rather than
 *    stored as comma-separated lists.
 *
 * 2. Second Normal Form (2NF):
 *    All non-key attributes depend on the entire primary key. Composite-key
 *    junction tables (book_authors, book_categories) contain only the foreign
 *    keys forming their composite PK, eliminating partial dependencies.
 *
 * 3. Third Normal Form (3NF):
 *    Transitive dependencies are removed: publisher details live in `publishers`
 *    (referenced by `books.publisher_id`), and customer profile data lives in
 *    `customers` (referenced by `orders.customer_id`). `order_items.unit_price`
 *    stores the historical purchase price snapshot, which depends on the order
 *    line item itself rather than the current catalog price.
 */

DROP DATABASE IF EXISTS bookstore_db;
CREATE DATABASE bookstore_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bookstore_db;

-- 1. Publishers
CREATE TABLE publishers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL UNIQUE,
    address VARCHAR(255),
    website VARCHAR(150),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Authors
CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    nationality VARCHAR(60),
    biography TEXT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Categories (supports hierarchical sub-genres via self-referencing parent_id)
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(80) NOT NULL UNIQUE,
    description TEXT,
    parent_id INT NULL,
    CONSTRAINT fk_cat_parent
        FOREIGN KEY (parent_id) REFERENCES categories(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Books
CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    publisher_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    price DECIMAL(10, 2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),
    publication_date DATE NOT NULL,
    CONSTRAINT fk_book_publisher
        FOREIGN KEY (publisher_id) REFERENCES publishers(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Book-Author junction table (M:N)
CREATE TABLE book_authors (
    book_id INT NOT NULL,
    author_id INT NOT NULL,
    PRIMARY KEY (book_id, author_id),
    CONSTRAINT fk_ba_book
        FOREIGN KEY (book_id) REFERENCES books(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_ba_author
        FOREIGN KEY (author_id) REFERENCES authors(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. Book-Category junction table (M:N)
CREATE TABLE book_categories (
    book_id INT NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (book_id, category_id),
    CONSTRAINT fk_bc_book
        FOREIGN KEY (book_id) REFERENCES books(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_bc_category
        FOREIGN KEY (category_id) REFERENCES categories(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 7. Customers
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    address VARCHAR(255) NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 8. Orders
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('pending', 'processing', 'shipped', 'delivered', 'cancelled') NOT NULL DEFAULT 'pending',
    total_amount DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0),
    shipping_address VARCHAR(255) NOT NULL,
    CONSTRAINT fk_order_cust
        FOREIGN KEY (customer_id) REFERENCES customers(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 9. Order Items
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    book_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price > 0),
    subtotal DECIMAL(10, 2) NOT NULL CHECK (subtotal >= 0),
    CONSTRAINT fk_oi_order
        FOREIGN KEY (order_id) REFERENCES orders(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_oi_book
        FOREIGN KEY (book_id) REFERENCES books(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 10. Reviews
CREATE TABLE reviews (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    customer_id INT NOT NULL,
    rating TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment TEXT,
    review_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_rev_book
        FOREIGN KEY (book_id) REFERENCES books(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_rev_customer
        FOREIGN KEY (customer_id) REFERENCES customers(id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================================================
-- Sample Data
-- ============================================================================

INSERT INTO publishers (name, address, website) VALUES
('O''Reilly Media', '1005 Gravenstein Hwy N, Sebastopol, CA', 'https://www.oreilly.com'),
('Pearson Education', '221 River St, Hoboken, NJ', 'https://www.pearson.com'),
('No Starch Press', '245 8th St, San Francisco, CA', 'https://nostarch.com'),
('Manning Publications', '20 Baldwin Rd, Shelter Island, NY', 'https://www.manning.com');

INSERT INTO authors (full_name, nationality, biography) VALUES
('Robert C. Martin', 'American', 'Software engineer and author of Clean Code.'),
('Martin Kleppmann', 'German', 'Researcher in distributed systems and databases.'),
('Luke Welling', 'Australian', 'Web developer and co-author of PHP & MySQL Web Development.'),
('Laura Thomson', 'Australian', 'Engineering leader and co-author of PHP & MySQL Web Development.'),
('Eric Matthes', 'American', 'Python educator and author of Python Crash Course.'),
('Jon Duckett', 'British', 'Author of HTML & CSS and JavaScript & jQuery.');

INSERT INTO categories (name, description, parent_id) VALUES
('Technology', 'Computing and software engineering books', NULL),
('Web Development', 'Frontend and backend web technologies', 1),
('Databases', 'Relational and NoSQL database systems', 1),
('Software Engineering', 'Architecture, clean code, and best practices', 1),
('Programming Languages', 'Python, PHP, JavaScript, and more', 1);

INSERT INTO books (publisher_id, title, isbn, price, stock, publication_date) VALUES
(2, 'Clean Code', '9780132350884', 42.00, 30, '2008-08-01'),
(1, 'Designing Data-Intensive Applications', '9781449373320', 48.00, 20, '2017-03-16'),
(2, 'PHP and MySQL Web Development', '9780321833891', 45.00, 25, '2016-09-25'),
(3, 'Python Crash Course', '9781718502703', 35.00, 40, '2023-01-10'),
(1, 'Learning PHP, MySQL & JavaScript', '9781492093824', 50.00, 18, '2021-07-06'),
(4, 'SQL in Action', '9781617299999', 38.00, 15, '2022-05-12'),
(2, 'HTML and CSS: Design and Build Websites', '9781118008188', 29.00, 35, '2011-11-08'),
(1, 'Clean Architecture', '9780134494166', 44.00, 22, '2017-09-20');

INSERT INTO book_authors (book_id, author_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(3, 4), -- Co-authored book
(4, 5),
(5, 3),
(6, 2),
(7, 6),
(8, 1);

INSERT INTO book_categories (book_id, category_id) VALUES
(1, 4),
(2, 3), (2, 4),
(3, 2), (3, 3), (3, 5),
(4, 5),
(5, 2), (5, 3),
(6, 3),
(7, 2),
(8, 4);

INSERT INTO customers (full_name, email, password_hash, address) VALUES
('Nguyen Van An',   'an.nv@example.com',   '$2y$10$hashplaceholder1', '12 Xuan Thuy, Cau Giay, Hanoi'),
('Tran Thi Bich',   'bich.tt@example.com', '$2y$10$hashplaceholder2', '45 Nguyen Hue, District 1, HCMC'),
('Le Hoang Cuong',  'cuong.lh@example.com','$2y$10$hashplaceholder3', '78 Le Duan, Hai Chau, Da Nang'),
('Pham Minh Dung',  'dung.pm@example.com', '$2y$10$hashplaceholder4', '22 Tran Phu, Ha Dong, Hanoi'),
('Hoang Thu Ha',    'ha.ht@example.com',   '$2y$10$hashplaceholder5', '99 Kim Ma, Ba Dinh, Hanoi');

INSERT INTO orders (customer_id, order_date, status, total_amount, shipping_address) VALUES
(1, '2026-02-14 10:30:00', 'delivered', 132.00, '12 Xuan Thuy, Cau Giay, Hanoi'),
(1, '2026-05-20 14:15:00', 'delivered',  83.00, '12 Xuan Thuy, Cau Giay, Hanoi'),
(2, '2026-03-08 09:00:00', 'delivered', 120.00, '45 Nguyen Hue, District 1, HCMC'),
(2, '2026-08-19 16:45:00', 'shipped',    88.00, '45 Nguyen Hue, District 1, HCMC'),
(3, '2026-10-05 11:20:00', 'delivered',  77.00, '78 Le Duan, Hai Chau, Da Nang'),
(4, '2026-11-12 15:10:00', 'processing', 93.00, '22 Tran Phu, Ha Dong, Hanoi'),
(1, '2026-12-03 18:00:00', 'pending',    70.00, '12 Xuan Thuy, Cau Giay, Hanoi');
-- Note: Customer 5 (Hoang Thu Ha) intentionally has 0 orders for testing LEFT JOINs.

INSERT INTO order_items (order_id, book_id, quantity, unit_price, subtotal) VALUES
(1, 1, 2, 42.00, 84.00),
(1, 2, 1, 48.00, 48.00),
(2, 3, 1, 45.00, 45.00),
(2, 6, 1, 38.00, 38.00),
(3, 4, 2, 35.00, 70.00),
(3, 5, 1, 50.00, 50.00),
(4, 8, 2, 44.00, 88.00),
(5, 2, 1, 48.00, 48.00),
(5, 7, 1, 29.00, 29.00),
(6, 3, 1, 45.00, 45.00),
(6, 2, 1, 48.00, 48.00),
(7, 4, 2, 35.00, 70.00);

INSERT INTO reviews (book_id, customer_id, rating, comment, review_date) VALUES
(1, 1, 5, 'Essential reading for writing maintainable code.', '2026-02-20 12:00:00'),
(2, 1, 5, 'Deep and practical coverage of distributed data systems.', '2026-02-22 09:30:00'),
(3, 1, 4, 'Great hands-on guide for PHP and MySQL.', '2026-06-01 14:00:00'),
(6, 1, 4, 'Very clear SQL examples.', '2026-06-05 16:20:00'),
(4, 2, 5, 'Best beginner Python book.', '2026-03-15 10:15:00'),
(5, 2, 4, 'Covers the full stack nicely.', '2026-03-18 11:40:00'),
(8, 2, 5, 'Solid architectural principles.', '2026-08-25 19:00:00'),
(2, 3, 5, 'A masterpiece on data engineering.', '2026-10-12 08:45:00'),
(7, 3, 4, 'Beautifully illustrated HTML/CSS reference.', '2026-10-14 13:10:00'),
(3, 4, 3, 'Helpful, though a few examples are older.', '2026-11-20 17:30:00'),
(1, 5, 2, 'A bit dense for complete beginners.', '2026-12-01 20:00:00');
