--
-- This script creates a complete relational database for an E-commerce Store.
-- The design includes well-structured tables, primary and foreign key constraints,
-- and other integrity rules to ensure data consistency.
--

--
-- Step 1: Create the database
--
CREATE DATABASE IF NOT EXISTS `ecommerce_store`;

--
-- Use the newly created database
--
USE `ecommerce_store`;

--
-- Step 2: Create the Customers table
--
-- This table stores information about each customer.
-- `customer_id` is the primary key.
-- `email` is unique to prevent duplicate accounts.
--
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--
-- Step 3: Create the Products table
--
-- This table stores details about all the products available for sale.
-- `product_id` is the primary key.
-- `price` and `stock_quantity` are set to be non-negative.
--
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    stock_quantity INT NOT NULL CHECK (stock_quantity >= 0),
    date_added TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--
-- Step 4: Create the Orders table
--
-- This table represents a single order placed by a customer.
-- `order_id` is the primary key.
-- It has a many-to-one relationship with the Customers table.
-- `customer_id` is a foreign key referencing the Customers table.
-- `status` is constrained to specific values.
--
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled') NOT NULL DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

--
-- Step 5: Create the Order_Items table
--
-- This is a junction table to handle the many-to-many relationship between Orders and Products.
-- It links a product to a specific order and stores the quantity ordered.
-- The composite primary key ensures each product appears only once per order.
--
CREATE TABLE Order_Items (
    order_item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

--
-- Step 6: Create the Shipments table
--
-- This table tracks the shipment details for each order.
-- It has a one-to-one relationship with the Orders table, as each order typically has one shipment.
-- `order_id` is both the primary key and a foreign key.
--
CREATE TABLE Shipments (
    order_id INT PRIMARY KEY,
    tracking_number VARCHAR(100) UNIQUE NOT NULL,
    shipping_date DATE,
    delivery_date DATE,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

--
-- Step 7: Create the Categories table
--
-- This table stores product categories, allowing for organization and filtering.
-- `category_id` is the primary key.
--
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

--
-- Step 8: Create a junction table for Products and Categories
--
-- This handles the many-to-many relationship, as a product can belong to multiple categories,
-- and a category can contain multiple products.
--
CREATE TABLE Product_Categories (
    product_id INT NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (product_id, category_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
