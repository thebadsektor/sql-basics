Common

```
-- Show all databases
SHOW DATABASES;

-- Use a database
USE simple_library_db;

-- Show tables in current DB
SHOW TABLES;

-- Describe table schema
DESCRIBE Books;
```

CRUD Operations

Insert (Create)

```
-- Add a new book
INSERT INTO Books (title, author, publication_year, genre)
VALUES ('The Hobbit', 'J.R.R. Tolkien', 1937, 'Fantasy');

-- Add a new member
INSERT INTO Members (first_name, last_name, email, join_date)
VALUES ('Alice', 'Smith', 'alice@example.com', CURDATE());

-- Loan out a book
INSERT INTO Loans (book_id, member_id, loan_date)
VALUES (1, 1, CURDATE());
```
Read
```
-- Get all books
SELECT * FROM Books;

-- Get all members
SELECT * FROM Members;

-- Get all loans
SELECT * FROM Loans;
```

Update
```
-- Mark a book as unavailable
UPDATE Books SET is_available = FALSE WHERE book_id = 1;

-- Update member email
UPDATE Members SET email = 'new_email@example.com' WHERE member_id = 1;
```

Delete
```
-- Delete a book (fails if it has loans, due to RESTRICT)
DELETE FROM Books WHERE book_id = 1;

-- Delete a member (also deletes their loans due to CASCADE)
DELETE FROM Members WHERE member_id = 1;
```

Joins

```
-- List all loans with book and member info
SELECT l.loan_id, b.title, m.first_name, m.last_name, l.loan_date, l.return_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id;

-- Find which members borrowed "The Hobbit"
SELECT m.first_name, m.last_name
FROM Loans l
JOIN Members m ON l.member_id = m.member_id
JOIN Books b ON l.book_id = b.book_id
WHERE b.title = 'The Hobbit';

-- Show currently loaned-out books (not yet returned)
SELECT b.title, m.first_name, m.last_name, l.loan_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE l.return_date IS NULL;
```

Aggregates & Reports

```
-- Count total books
SELECT COUNT(*) AS total_books FROM Books;

-- Count how many loans each member has made
SELECT m.first_name, m.last_name, COUNT(l.loan_id) AS loans_made
FROM Members m
LEFT JOIN Loans l ON m.member_id = l.member_id
GROUP BY m.member_id
ORDER BY loans_made DESC;

-- Count how many times each book has been borrowed
SELECT b.title, COUNT(l.loan_id) AS times_borrowed
FROM Books b
LEFT JOIN Loans l ON b.book_id = l.book_id
GROUP BY b.book_id
ORDER BY times_borrowed DESC;
```

Constraints in Action
```
-- Try to delete a book that still has loans (fails due to RESTRICT)
DELETE FROM Books WHERE book_id = 1;

-- Delete a member and all their loans (CASCADE)
DELETE FROM Members WHERE member_id = 2;
```

Admin & Utilities
```
-- Drop and recreate database
DROP DATABASE IF EXISTS simple_library_db;
CREATE DATABASE simple_library_db;

-- Export schema
mysqldump -u root simple_library_db > backup.sql;

-- Import schema/data
mysql -u root simple_library_db < backup.sql;
```
