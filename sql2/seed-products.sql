USE big_sales_db;

INSERT INTO products (name, category, brand, supplier_id, price, stock) VALUES
-- Electronics
('USB Flash Drive 32GB', 'Electronics', 'Sandisk', 1, 350.00, 120),
('Wireless Mouse', 'Electronics', 'Logitech', 1, 799.00, 80),
('Bluetooth Speaker', 'Electronics', 'JBL', 2, 1899.00, 45),
('Smartphone Charger', 'Electronics', 'Anker', 2, 499.00, 100),
('HDMI Cable 2m', 'Electronics', 'Belkin', 3, 250.00, 200),

-- Office
('Ballpen (Pack of 12)', 'Office', 'Faber-Castell', 4, 180.00, 300),
('A4 Bond Paper (500s)', 'Office', 'Double A', 4, 320.00, 150),
('Stapler Heavy Duty', 'Office', 'Deli', 5, 450.00, 60),
('Whiteboard Marker Set', 'Office', 'Pilot', 5, 220.00, 100),
('Paper Clips (Box)', 'Office', 'Mongol', 4, 55.00, 250),

-- Grocery
('Instant Noodles', 'Grocery', 'Lucky Me', 6, 18.50, 500),
('Canned Tuna 155g', 'Grocery', 'Century', 6, 39.00, 300),
('Bottled Water 1L', 'Grocery', 'Wilkins', 7, 25.00, 400),
('Cooking Oil 1L', 'Grocery', 'Minola', 7, 95.00, 200),
('Brown Sugar 1kg', 'Grocery', 'Domino', 7, 75.00, 150),

-- Clothing
('Basic T-Shirt', 'Clothing', 'Bench', 8, 220.00, 120),
('Denim Jeans', 'Clothing', 'Levis', 8, 1599.00, 60),
('Hoodie Sweatshirt', 'Clothing', 'Penshoppe', 8, 899.00, 70),
('Sports Jacket', 'Clothing', 'Adidas', 9, 2999.00, 40),
('Running Shorts', 'Clothing', 'Nike', 9, 799.00, 90),

-- Accessories
('Wrist Watch', 'Accessories', 'Casio', 10, 1250.00, 55),
('Sunglasses', 'Accessories', 'Ray-Ban', 10, 2999.00, 25),
('Leather Wallet', 'Accessories', 'Fossil', 10, 1899.00, 35),
('Backpack', 'Accessories', 'Jansport', 11, 1599.00, 45),
('Cap (Adjustable)', 'Accessories', 'New Era', 11, 899.00, 60),

-- Hardware
('Screwdriver Set', 'Hardware', 'Stanley', 12, 175.00, 100),
('Hammer', 'Hardware', 'Bosch', 12, 320.00, 80),
('Measuring Tape 5m', 'Hardware', 'Tajima', 12, 150.00, 70),
('Adjustable Wrench', 'Hardware', 'Black & Decker', 12, 295.00, 90),
('Power Drill', 'Hardware', 'Makita', 13, 3299.00, 30);