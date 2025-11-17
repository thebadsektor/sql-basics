-- seeds.sql
USE simple_library_db;

-- Insert 10 Books (we set explicit book_id values for predictability in the seeds)
INSERT INTO Books (book_id, title, author, publication_year, genre, is_available) VALUES
(1, 'To Kill a Mockingbird', 'Harper Lee', 1960, 'Fiction', TRUE),
(2, 'A Brief History of Time', 'Stephen Hawking', 1988, 'Science', TRUE),
(3, '1984', 'George Orwell', 1949, 'Fiction', TRUE),
(4, 'The Art of Computer Programming', 'Donald E. Knuth', 1968, 'Technology', TRUE),
(5, 'The Diary of a Young Girl', 'Anne Frank', 1947, 'Biography', TRUE),
(6, 'Green Eggs and Ham', 'Dr. Seuss', 1960, 'Children', TRUE),
(7, 'The Hobbit', 'J.R.R. Tolkien', 1937, 'Fantasy', TRUE),
(8, 'The Da Vinci Code', 'Dan Brown', 2003, 'Mystery', TRUE),
(9, 'Sapiens: A Brief History of Humankind', 'Yuval Noah Harari', 2011, 'Non-Fiction', TRUE),
(10, 'The Story of Art', 'E. H. Gombrich', 1950, 'Art', TRUE);

-- Insert 5 Members
INSERT INTO Members (member_id, first_name, last_name, email, join_date) VALUES
(1, 'John', 'Doe', 'john.doe@example.com', '2023-08-01'),
(2, 'Maria', 'Cruz', 'maria.cruz@example.com', '2024-01-15'),
(3, 'Camille', 'Ong', 'camille.ong@example.com', '2025-02-10'),
(4, 'Andres', 'Reyes', 'andres.reyes@example.com', '2022-11-20'),
(5, 'Liza', 'Santos', 'liza.santos@example.com', '2021-06-05');

-- Insert 7 Loans (some return_date NULL to represent currently checked-out books)
INSERT INTO Loans (loan_id, book_id, member_id, loan_date, return_date) VALUES
(1, 1, 1, '2025-09-01', '2025-09-10'),
(2, 2, 2, '2025-09-05', NULL),         -- currently checked out
(3, 3, 1, '2025-09-12', NULL),         -- currently checked out
(4, 4, 3, '2025-08-20', '2025-09-02'),
(5, 5, 4, '2025-09-15', NULL),         -- currently checked out
(6, 6, 5, '2024-12-01', '2025-01-01'),
(7, 7, 2, '2025-09-20', NULL);         -- currently checked out

-- Update book availability for books that are currently on loan (return_date IS NULL)
UPDATE Books
SET is_available = FALSE
WHERE book_id IN (
  SELECT book_id FROM Loans WHERE return_date IS NULL
);

-- DBMS (Query/ SQL Statements)
-- CRUD (Create [INSERT], Read [SELECT], Update, Delete)
-- INSERT Members
-- INSERT Books
-- INSERT Minimal Info (auto-increment, default)
-- SELECT ALL Columns (Viewing)
-- SELECT Specific Columns (Viewing)
-- INSERT Loans
-- Update Record
-- SELECT Members with filter (WHERE)
-- DELETE

-- ON DELETE RESTRICT
-- ON DELETE CASCADE
-- ON UPDATE CASCADE

-- INSERT Loan
-- 1 member na walang loan
-- 1 book na walang loan
--- 1 book na naka loan

--Borrow Transaction
-- INSERT Loan record
-- UPDATE availability of the book borrowed

--Return Transaction
-- Update loan record with a return date
-- Update availability of the book returned

-- Turn off foreign key checks
-- TRUNCATE
-- Turn on foreign key checks

-- RUN SQL statements from SQL Scripts (.sql)

