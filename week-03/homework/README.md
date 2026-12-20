# Week 03 — Homework 03: Multi-Page Registration & Survey

## Task
Build a 3-page registration, survey, and summary flow using PHP sessions, server-side validation, and redirects.

## Files
| File | Purpose |
|---|---|
| `register.php` | Page 1: Registration form with inline validation errors and value preservation |
| `survey.php` | Page 2: Developer survey guarded by registration session |
| `summary.php` | Page 3: Final summary page with htmlspecialchars() and Start Over reset |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open `http://localhost/INS3064-23070822/week-03/homework/register.php`.

## What I built
- A complete 3-step registration and survey workflow backed by `$_SESSION`.

## What I learned
- Handling POST form submissions with $_POST and server-side validation.
- Preventing XSS with htmlspecialchars() and retaining valid form inputs.
- Managing multi-page state and redirects using PHP sessions and header().

## Problems and how I solved them
- Added session guards on `survey.php` and `summary.php` to redirect incomplete flows back to `register.php`.

## Demo video
https://youtu.be/6ZIglGwCACw
