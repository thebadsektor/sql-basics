# Simple Library Management System
##### Gerald Villaran <br> Information Management © 2025

## Introduction
Every library needs a way to keep track of its books, members, and borrowing activities.  This project shows how to design a simple **database system** to manage those records using **SQL**.  

![Alt text for accessibility](images/chaeyong.png)

By studying this example, you’ll see how data is organized into **tables**, how they are linked through **relationships**, and how we can query them to answer real-world questions.

## Overview
This project implements a simple **relational database** for a library. It focuses on backend **SQL**: schema design, data population (seeds), and example queries demonstrating **CRUD** and **JOIN** operations.

![Alt text for accessibility](images/diagram.png)

**Entity-Relationship Diagram (ERD)** — a visual map showing how tables (Books, Members, Loans) are connected in the library database.

**Files**

```bash
simple-library-db/
├── README.md
└── sql/
    ├── schema.sql
    ├── seeds.sql
    └── queries.sql
```

## Database Schema Design

### Tables & Relationships
1. **Books**
   - `book_id` (PK) — INT AUTO_INCREMENT
   - `title` — `VARCHAR(255)` — chosen for typical book title lengths; `VARCHAR(255)` is sufficient and indexed efficiently
   - `author` — `VARCHAR(255)`
   - `publication_year` — `YEAR` — constrains to a year value
   - `genre` — `ENUM(...)` — restricts to known categories (prevents typos)
   - `is_available` — `BOOLEAN` — quick flag for availability

2. **Members**
   - `member_id` (PK) — INT AUTO_INCREMENT
   - `first_name`, `last_name` — `VARCHAR(100)`
   - `email` — `VARCHAR(255)` and `UNIQUE` to prevent duplicates
   - `join_date` — `DATE` with default `CURRENT_DATE`

3. **Loans**
   - `loan_id` (PK) — INT AUTO_INCREMENT
   - `book_id` (FK -> Books.book_id)
   - `member_id` (FK -> Members.member_id)
   - `loan_date` — `DATE`, default `CURRENT_DATE`
   - `return_date` — `DATE NULL` (NULL means not returned yet)

**Relationships**
- `Loans.book_id` -> `Books.book_id` (ON DELETE RESTRICT, ON UPDATE CASCADE)
    - A book can appear in many loans, but each loan references exactly one book. A book can’t be deleted if it still has loan records.
- `Loans.member_id` -> `Members.member_id` (ON DELETE CASCADE, ON UPDATE CASCADE)
    - A member can have many loans, but each loan belongs to exactly one member. If a member is deleted, all their loan records are also deleted.

---

## Why these data types?
- `VARCHAR(255)` for `title` and `author`: most titles/authors fit within 255 chars; using `VARCHAR` avoids fixed-width wastefulness of `CHAR`.
- `YEAR` for `publication_year`: semantically correct and restricts to valid year values.
- `ENUM` for `genre`: keeps data consistent (class-scope assignment). If you expect many genres or dynamic genres, a separate `Genres` table would be better; for this course project `ENUM` is simpler.
- `BOOLEAN` for `is_available`: easy to read and query; in MySQL it's a synonym for TINYINT(1).
- `DATE` for `join_date`, `loan_date`, `return_date`: precise date storage.

---