-- queries.sql
USE simple_library_db;

-- 1) Retrieve all books from the Books table
-- Description: Lists every book record and shows current availability.
SELECT * FROM Books;

-- 2) Find a specific member by their name using a WHERE clause
-- Description: Find a member whose first and last name matches (exact match).
-- Example: find John Doe
SELECT * FROM Members
WHERE first_name = 'John' AND last_name = 'Doe';

-- Alternative (case-insensitive / partial match)
-- SELECT * FROM Members WHERE CONCAT(first_name, ' ', last_name) LIKE '%John Doe%';

-- 3) Update a member's email address
-- Description: Update member with member_id = 3 (Camille) to a new email address.
UPDATE Members
SET email = 'camille.updated@example.com'
WHERE member_id = 3;

-- 4) Delete a book record from the Books table
-- Description: Remove the book with book_id = 10 from the collection.
-- Note: This will fail if there are foreign key restrictions due to active loans.
DELETE FROM Books
WHERE book_id = 10;

-- 5) List all books currently borrowed by a specific member (JOIN)
-- Description: For a named member (John Doe), list current borrowed books (return_date IS NULL).
SELECT
  b.book_id,
  b.title,
  b.author,
  l.loan_date
FROM Loans l
JOIN Books b ON l.book_id = b.book_id
JOIN Members m ON l.member_id = m.member_id
WHERE m.first_name = 'John'
  AND m.last_name = 'Doe'
  AND l.return_date IS NULL;

-- 6) Add a new column to the Books table called publisher (VARCHAR(100))
-- Description: Alters the Books table to include publisher information.
ALTER TABLE Books
ADD COLUMN publisher VARCHAR(100);


SELECT Loans.loan_id, Members.first_name, Books.title, Loans.loan_date
FROM Loans
JOIN Members ON Loans.member_id = Members.member_id
JOIN Books ON Loans.book_id = Books.book_id;