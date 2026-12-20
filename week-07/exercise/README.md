# Week 07 — Exercise 07: Advanced SQL

## Task
Write JOIN, aggregate reporting, and CTE/window-function queries on shop_db.

## Files
| File | Purpose |
|---|---|
| `session07_exercise.sql` | Setup script + Exercises A, B, and C (JOINs, reports, month-over-month growth) |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Import or run `session07_exercise.sql` in phpMyAdmin.

## What I built
- Self-contained setup plus 13 advanced queries covering JOINs, derived tables, and LAG().

## What I learned
- Using INNER JOIN, LEFT JOIN, and IS NULL to find matched and unmatched records.
- Writing subqueries, derived tables, CTEs, and window functions (LAG).
- Creating reusable SQL views and multi-technique reporting queries.

## Problems and how I solved them
- Used a CTE with `LAG()` for clean month-over-month revenue growth calculation.

## Demo video
https://youtu.be/NNmw76-30CU
