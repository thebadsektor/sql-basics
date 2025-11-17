CREATE TABLE Books (
  book_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  author VARCHAR(255) NOT NULL,
  publication_year YEAR,
  genre ENUM('Fiction','Science','History','Biography',
  'Children','Fantasy','Mystery','Non-Fiction',
  'Technology','Art') 
  DEFAULT 'Fiction',
  is_available BOOLEAN NOT NULL DEFAULT TRUE
);