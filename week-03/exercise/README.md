# Week 03 — Exercise 03: Dynamic Websites and Forms

## Task
Build validated POST forms for contact messages, arithmetic calculations, and session-based login attempt tracking.

## Files
| File | Purpose |
|---|---|
| `contact.php` | Exercise A: Contact form with email, phone regex, and length validation |
| `calculator.php` | Exercise B: Web calculator with numeric checks and zero-division protection |
| `login.php` | Exercise C (Bonus): Login form locking after 3 failed attempts via $_SESSION |

## How to run
1. Start Apache and MySQL in XAMPP.
2. Open `http://localhost/INS3064-23070822/week-03/exercise/contact.php` (and `calculator.php`, `login.php`).

## What I built
- Three form-handling PHP pages with server-side validation and session state.

## What I learned
- Handling POST form submissions with $_POST and server-side validation.
- Preventing XSS with htmlspecialchars() and retaining valid form inputs.
- Managing multi-page state and redirects using PHP sessions and header().

## Problems and how I solved them
- Called `session_start()` before any HTML output to support redirects and attempt counters.

## Demo video
https://youtu.be/T44KS155s-8
