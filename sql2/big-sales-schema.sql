-- Create database
CREATE DATABASE IF NOT EXISTS big_sales_db;
USE big_sales_db;

-- 1️⃣ Suppliers (must come first)
CREATE TABLE suppliers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  contact_person VARCHAR(100),
  contact_number VARCHAR(50),
  address VARCHAR(255),
  join_date DATE DEFAULT (CURRENT_DATE)
);

-- 2️⃣ Branches
CREATE TABLE branches (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  city VARCHAR(100),
  manager VARCHAR(100),
  open_date DATE DEFAULT (CURRENT_DATE)
);

-- 3️⃣ Customers
CREATE TABLE customers (
  id INT AUTO_INCREMENT PRIMARY KEY,
  firstname VARCHAR(100) NOT NULL,
  lastname VARCHAR(100) NOT NULL,
  gender ENUM('Male','Female','Other') DEFAULT 'Other',
  contact VARCHAR(100),
  city VARCHAR(100),
  join_date DATE NOT NULL
);

-- 4️⃣ Products (depends on suppliers)
CREATE TABLE products (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  category ENUM('Electronics', 'Office', 'Grocery', 'Clothing', 'Accessories', 'Hardware') DEFAULT 'Grocery',
  brand VARCHAR(100),
  supplier_id INT,
  price DECIMAL(10,2) NOT NULL,
  stock INT DEFAULT 0,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id)
);

-- 5️⃣ Receipts (depends on customers and branches)
CREATE TABLE receipts (
  id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT NOT NULL,
  sale_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  branch_id INT,
  payment_method ENUM('Cash', 'Card', 'Online', 'GCash', 'Other') DEFAULT 'Cash',
  total_amount DECIMAL(10,2) DEFAULT 0,
  FOREIGN KEY (customer_id) REFERENCES customers(id),
  FOREIGN KEY (branch_id) REFERENCES branches(id)
);

-- 6️⃣ Receipt Items (depends on receipts and products)
CREATE TABLE receipt_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  receipt_id INT NOT NULL,
  product_id INT NOT NULL,
  quantity INT NOT NULL,
  price_each DECIMAL(10,2) NOT NULL,
  discount DECIMAL(10,2) DEFAULT 0,
  FOREIGN KEY (receipt_id) REFERENCES receipts(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);