CREATE DATABASE IF NOT EXISTS simple_sales_db;
USE simple_sales_db;

CREATE TABLE products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  category ENUM('Electronics', 'Office', 'Grocery', 'Clothing', 'Accessories', 'Hardware') DEFAULT 'Grocery',
  price DECIMAL(10,2) NOT NULL,
  stock INT DEFAULT 0
);

CREATE TABLE customers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  firstname VARCHAR(100) NOT NULL,
  lastname VARCHAR(100) NOT NULL,
  contact VARCHAR(100),
  join_date DATE NOT NULL
);

CREATE TABLE receipts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  sale_date DATE NOT NULL,
  payment_method ENUM('Cash', 'Card', 'Online', 'GCash', 'Other') DEFAULT 'Cash',
  total_amount DECIMAL(10,2) DEFAULT 0,
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE receipt_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  receipt_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  price_each DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (receipt_id) REFERENCES receipts(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);
