CREATE TABLE Loans (
  loan_id INT AUTO_INCREMENT PRIMARY KEY,
  book_id INT NOT NULL,
  member_id INT NOT NULL,
  loan_date DATE NOT NULL,
  return_date DATE DEFAULT NULL,
  CONSTRAINT fk_loan_book FOREIGN KEY (book_id)
    REFERENCES Books(book_id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT fk_loan_member FOREIGN KEY (member_id)
    REFERENCES Members(member_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);