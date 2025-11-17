-- Products
INSERT INTO products (name, category, price, stock) VALUES
('USB Flash Drive 32GB', 'Electronics', 350.00, 50),
('Notebook', 'Office', 45.75, 120),
('Instant Noodles', 'Grocery', 18.50, 300),
('Basic T-Shirt', 'Clothing', 220.00, 80),
('Screwdriver Set', 'Hardware', 175.00, 30);

-- Customers
INSERT INTO customers (firstname, lastname, contact, join_date) VALUES
('Juan', 'Dela Cruz', '09170000001', '2025-01-12'),
('Maria', 'Santos', '09180000002', '2024-12-22'),
('Linda', 'Tan', '09190000003', '2025-03-08');

-- Receipts
INSERT INTO receipts (customer_id, sale_date, payment_method, total_amount) VALUES
(1, '2025-03-22', 'Cash', 0),
(2, '2025-04-01', 'Card', 0),
(3, '2025-04-02', 'Online', 0);

-- ReceiptItems for Receipt 1
INSERT INTO receipt_items (receipt_id, product_id, quantity, price_each) VALUES
(1, 1, 2, 350.00),
(1, 3, 5, 18.50);

-- Update receipt's total_amount after entering all items
UPDATE receipts SET total_amount = (SELECT SUM(quantity * price_each) FROM receipt_items WHERE receipt_id = 1) WHERE id = 1;