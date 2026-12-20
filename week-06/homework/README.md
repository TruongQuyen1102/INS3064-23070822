# Week 06 — Homework 06: Online Bookstore Database & ERD

## Task
Design a 10-table 3NF Online Bookstore database with an ERD and realistic sample data.

## Files
| File | Purpose |
|---|---|
| `bookstore_erd.md` | Text-based ERD with all 10 entities, attributes, keys, and cardinalities |
| `bookstore_db.sql` | 3NF schema, constraints, and sample data for books, authors, orders, and reviews |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Import or run `bookstore_db.sql` in phpMyAdmin.

## What I built
- A 10-table `bookstore_db` schema with M:N `book_authors` and `book_categories` junction tables.

## What I learned
- Applying 1NF, 2NF, and 3NF normalization rules to eliminate data redundancy.
- Resolving many-to-many (M:N) relationships using composite-key junction tables.
- Documenting entities, attributes, and cardinality in an ERD.

## Problems and how I solved them
- Included edge-case seed data (a zero-order customer, co-authored books, and multi-category books) for Week 07 queries.

## Demo video
https://youtu.be/I_pdkcVdpEo
