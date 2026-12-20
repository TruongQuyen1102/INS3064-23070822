# Week 05 — Exercise 05: Introduction to SQL

## Task
Write CRUD, advanced SELECT, and business reporting queries against shop_db.

## Files
| File | Purpose |
|---|---|
| `session05_exercise.sql` | Exercises A, B, and C: CRUD, pagination, aggregates, and CASE/variable reports |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Ensure `shop_db` exists (from Week 04), then run `session05_exercise.sql` in phpMyAdmin.

## What I built
- Full set of CRUD queries, aggregate summaries, and inventory value reports.

## What I learned
- Performing CRUD operations (INSERT, SELECT, UPDATE, DELETE) in SQL.
- Filtering, sorting, and paginating results with WHERE, ORDER BY, LIMIT, and OFFSET.
- Aggregating and joining relational tables with GROUP BY, HAVING, and JOIN.

## Problems and how I solved them
- Used `COALESCE()` in category reports so categories without products show 0 instead of NULL.

## Demo video
https://youtu.be/9BAjIOXLyJQ
