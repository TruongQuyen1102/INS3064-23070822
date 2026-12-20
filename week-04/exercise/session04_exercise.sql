-- ============================================================================
-- Name: Truong My Quyen
-- Student ID: 23070822
-- Assignment: Week 04 - In-Class Exercises A, B, and C
-- Date: 2026-12-20
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Exercise A: Student Database (student_management01)
-- ----------------------------------------------------------------------------
DROP DATABASE IF EXISTS student_management01;
CREATE DATABASE student_management01 CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE student_management01;

CREATE TABLE classes (
    class_id INT AUTO_INCREMENT PRIMARY KEY,
    class_name VARCHAR(50) NOT NULL UNIQUE,
    academic_year VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    gender ENUM('Male', 'Female', 'Other') NOT NULL,
    date_of_birth DATE,
    class_id INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_student_class
        FOREIGN KEY (class_id) REFERENCES classes(class_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;

DESCRIBE classes;
DESCRIBE students;

-- Bonus: Insert 2 classes and 5 students
INSERT INTO classes (class_name, academic_year) VALUES
('INS3064-01', '2026-2027'),
('INS3064-02', '2026-2027');

INSERT INTO students (full_name, email, gender, date_of_birth, class_id) VALUES
('Nguyen Van An', 'an.nv@vnu.edu.vn', 'Male', '2005-03-15', 1),
('Tran Thi Bich', 'bich.tt@vnu.edu.vn', 'Female', '2005-07-22', 1),
('Le Hoang Cuong', 'cuong.lh@vnu.edu.vn', 'Male', '2005-01-10', 1),
('Pham Minh Dung', 'dung.pm@vnu.edu.vn', 'Female', '2005-11-05', 2),
('Hoang Thu Ha', 'ha.ht@vnu.edu.vn', 'Female', '2005-09-18', 2);

-- ----------------------------------------------------------------------------
-- Exercise B: Product Database (shop_db)
-- ----------------------------------------------------------------------------
DROP DATABASE IF EXISTS shop_db;
CREATE DATABASE shop_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE shop_db;

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NULL,
    product_name VARCHAR(150) NOT NULL,
    price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    stock_qty INT NOT NULL DEFAULT 0 CHECK (stock_qty >= 0),
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category
        FOREIGN KEY (category_id) REFERENCES categories(category_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Bonus: Insert 4 categories and 8 products
INSERT INTO categories (category_name, description) VALUES
('Smartphones', 'Mobile phones and accessories'),
('Laptops', 'Personal and business laptops'),
('Audio', 'Headphones and speakers'),
('Accessories', 'Cables, chargers, and cases');

INSERT INTO products (category_id, product_name, price, stock_qty, is_active) VALUES
(1, 'iPhone 15', 999.00, 25, 1),
(1, 'Samsung Galaxy S24', 899.00, 30, 1),
(2, 'MacBook Pro 14', 1999.00, 12, 1),
(2, 'Dell XPS 13', 1499.00, 15, 1),
(3, 'AirPods Pro 2', 249.00, 50, 1),
(3, 'Sony WH-1000XM5', 349.00, 20, 1),
(4, 'USB-C Fast Charger', 29.99, 100, 1),
(4, 'Legacy Micro-USB Cable', 9.99, 0, 0);

-- ----------------------------------------------------------------------------
-- Exercise C: Library Database (library_db)
-- ----------------------------------------------------------------------------
DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE library_db;

CREATE TABLE books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(120) NOT NULL,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    total_copies INT NOT NULL DEFAULT 1 CHECK (total_copies >= 0),
    available_copies INT NOT NULL DEFAULT 1 CHECK (available_copies >= 0)
) ENGINE=InnoDB;

CREATE TABLE members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    joined_at DATE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE borrowings (
    borrowing_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    member_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE NULL,
    status ENUM('borrowed', 'returned', 'overdue') NOT NULL DEFAULT 'borrowed',
    CONSTRAINT fk_borrow_book
        FOREIGN KEY (book_id) REFERENCES books(book_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,
    CONSTRAINT fk_borrow_member
        FOREIGN KEY (member_id) REFERENCES members(member_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;

-- Bonus: Insert 5 books, 3 members, and 5 borrowings
INSERT INTO books (title, author, isbn, total_copies, available_copies) VALUES
('Clean Code', 'Robert C. Martin', '9780132350884', 5, 4),
('PHP & MySQL Web Development', 'Luke Welling', '9780321833891', 4, 3),
('Database System Concepts', 'Abraham Silberschatz', '9780078022159', 3, 2),
('The Pragmatic Programmer', 'Andrew Hunt', '9780135957059', 4, 4),
('Designing Data-Intensive Applications', 'Martin Kleppmann', '9781449373320', 2, 1);

INSERT INTO members (full_name, email, phone, is_active, joined_at) VALUES
('Nguyen Minh Tuan', 'tuan.nm@vnu.edu.vn', '0901234567', 1, '2026-01-15'),
('Tran Thu Trang', 'trang.tt@vnu.edu.vn', '0912345678', 1, '2026-02-20'),
('Le Duc Anh', 'anh.ld@vnu.edu.vn', '0923456789', 1, '2026-03-10');

INSERT INTO borrowings (book_id, member_id, borrow_date, due_date, return_date, status) VALUES
(1, 1, '2026-11-01', '2026-11-15', '2026-11-12', 'returned'),
(2, 1, '2026-12-01', '2026-12-15', NULL, 'overdue'),
(3, 2, '2026-12-10', '2026-12-24', NULL, 'borrowed'),
(5, 3, '2026-12-12', '2026-12-26', NULL, 'borrowed'),
(1, 2, '2026-10-05', '2026-10-19', '2026-10-18', 'returned');
