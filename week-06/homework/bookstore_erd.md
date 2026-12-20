# Online Bookstore — Entity-Relationship Diagram (ERD)

## 1. Entities and Attributes

### `publishers`
| Column | Key | Type | Notes |
|---|---|---|---|
| `id` | PK | INT | Auto-increment |
| `name` | UQ | VARCHAR(120) | Publisher name |
| `address` | | VARCHAR(255) | |
| `website` | | VARCHAR(150) | |
| `created_at` | | DATETIME | Default CURRENT_TIMESTAMP |

### `authors`
| Column | Key | Type | Notes |
|---|---|---|---|
| `id` | PK | INT | Auto-increment |
| `full_name` | | VARCHAR(120) | Author full name |
| `nationality` | | VARCHAR(60) | |
| `biography` | | TEXT | |

### `categories`
| Column | Key | Type | Notes |
|---|---|---|---|
| `id` | PK | INT | Auto-increment |
| `name` | UQ | VARCHAR(80) | Category/genre name |
| `description` | | TEXT | |
| `parent_id` | FK | INT | Self-reference to `categories(id)` (nullable) |

### `books`
| Column | Key | Type | Notes |
|---|---|---|---|
| `id` | PK | INT | Auto-increment |
| `publisher_id` | FK | INT | References `publishers(id)` |
| `title` | | VARCHAR(200) | Book title |
| `isbn` | UQ | VARCHAR(20) | Unique ISBN-13 |
| `price` | | DECIMAL(10,2) | `CHECK (price > 0)` |
| `stock` | | INT | `CHECK (stock >= 0)` |
| `publication_date` | | DATE | |

### `book_authors` (Junction Table: M:N)
| Column | Key | Type | Notes |
|---|---|---|---|
| `book_id` | PK, FK | INT | References `books(id)` |
| `author_id` | PK, FK | INT | References `authors(id)` |

### `book_categories` (Junction Table: M:N)
| Column | Key | Type | Notes |
|---|---|---|---|
| `book_id` | PK, FK | INT | References `books(id)` |
| `category_id` | PK, FK | INT | References `categories(id)` |

### `customers`
| Column | Key | Type | Notes |
|---|---|---|---|
| `id` | PK | INT | Auto-increment |
| `full_name` | | VARCHAR(120) | |
| `email` | UQ | VARCHAR(120) | |
| `password_hash` | | VARCHAR(255) | |
| `address` | | VARCHAR(255) | |
| `created_at` | | DATETIME | Default CURRENT_TIMESTAMP |

### `orders`
| Column | Key | Type | Notes |
|---|---|---|---|
| `id` | PK | INT | Auto-increment |
| `customer_id` | FK | INT | References `customers(id)` |
| `order_date` | | DATETIME | Default CURRENT_TIMESTAMP |
| `status` | | ENUM | `pending`, `processing`, `shipped`, `delivered`, `cancelled` |
| `total_amount` | | DECIMAL(10,2) | `CHECK (total_amount >= 0)` |
| `shipping_address` | | VARCHAR(255) | |

### `order_items` (Line Items: M:N between `orders` and `books`)
| Column | Key | Type | Notes |
|---|---|---|---|
| `id` | PK | INT | Auto-increment |
| `order_id` | FK | INT | References `orders(id)` |
| `book_id` | FK | INT | References `books(id)` |
| `quantity` | | INT | `CHECK (quantity > 0)` |
| `unit_price` | | DECIMAL(10,2) | Snapshot price at purchase |
| `subtotal` | | DECIMAL(10,2) | `quantity * unit_price` |

### `reviews`
| Column | Key | Type | Notes |
|---|---|---|---|
| `id` | PK | INT | Auto-increment |
| `book_id` | FK | INT | References `books(id)` |
| `customer_id` | FK | INT | References `customers(id)` |
| `rating` | | TINYINT | `CHECK (rating BETWEEN 1 AND 5)` |
| `comment` | | TEXT | |
| `review_date` | | DATETIME | Default CURRENT_TIMESTAMP |

---

## 2. Relationships & Cardinality (Text Diagram)

```text
+-------------+       1 : N       +-------------+
| publishers  |------------------>|    books    |
+-------------+                   +-------------+
                                     |   |   |
          +--------------------------+   |   +--------------------------+
          | M:N (via book_authors)       | M:N (via book_categories)    | 1:N
          v                              v                              v
   +--------------+              +--------------+                +-------------+
   | book_authors |              |book_categories|               |   reviews   |
   +--------------+              +--------------+                +-------------+
          ^                              ^                              ^
          | N:1                          | N:1                          | N:1
   +-------------+               +--------------+                +-------------+
   |   authors   |               |  categories  |                |  customers  |
   +-------------+               | (self 1:N)   |                +-------------+
                                 +--------------+                       |
                                                                        | 1:N
                                                                        v
   +-------------+       1 : N       +-------------+             +-------------+
   |    books    |------------------>| order_items |<------------|   orders    |
   +-------------+                   +-------------+    1 : N    +-------------+
```

## 3. Third Normal Form (3NF) Summary
- **1NF:** Every column holds atomic values (no comma-separated authors or categories in `books`).
- **2NF:** Every non-key attribute depends on the full primary key; junction tables (`book_authors`, `book_categories`) use composite primary keys `(book_id, author_id)` and `(book_id, category_id)` with no partial dependencies.
- **3NF:** Non-key attributes depend only on their table's primary key. Publisher details (`address`, `website`) are stored in `publishers` rather than `books`, and customer details (`email`, `address`) are stored in `customers` rather than `orders` (shipping address on `orders` is a historical snapshot for that specific order).
