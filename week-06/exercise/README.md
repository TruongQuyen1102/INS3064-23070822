# Week 06 — Exercise 06: Database Design

## Task
Design schemas for a blog platform, an e-commerce store, and normalize a flat student-course table to 3NF.

## Files
| File | Purpose |
|---|---|
| `session06_exercise.sql` | Exercises A, B, and C: Blog DB, E-commerce DB, and 3NF normalized university DB |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Import or run `session06_exercise.sql` in phpMyAdmin.

## What I built
- Three normalized schemas including self-referencing categories and composite-key junction tables.

## What I learned
- Applying 1NF, 2NF, and 3NF normalization rules to eliminate data redundancy.
- Resolving many-to-many (M:N) relationships using composite-key junction tables.
- Documenting entities, attributes, and cardinality in an ERD.

## Problems and how I solved them
- Added a JOIN query at the end of Exercise C to prove the 3NF tables reconstruct all 5 original rows.

## Demo video
https://youtu.be/Ch4EN6ShWdc
