# Week 07 — Homework 07: Bookstore Advanced Queries

## Task
Write 10 advanced MySQL 8.0+ queries (JOINs, GROUP BY, HAVING, subqueries, VIEW, and monthly report) on bookstore_db.

## Files
| File | Purpose |
|---|---|
| `bookstore_queries.sql` | 10 numbered, commented advanced SQL queries with expected output blocks |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Ensure `bookstore_db` exists (from Week 06 Homework), then run `bookstore_queries.sql` in phpMyAdmin.

## What I built
- 10 advanced queries including `v_book_sales_summary` view and a 12-month revenue report CTE.

## What I learned
- Using INNER JOIN, LEFT JOIN, and IS NULL to find matched and unmatched records.
- Writing subqueries, derived tables, CTEs, and window functions (LAG).
- Creating reusable SQL views and multi-technique reporting queries.

## Problems and how I solved them
- Used a `HAVING SUM(...) = (SELECT MAX(...))` subquery instead of `LIMIT` to properly handle best-selling author ties.

## Demo video
https://youtu.be/LfIfD_MOPRM
