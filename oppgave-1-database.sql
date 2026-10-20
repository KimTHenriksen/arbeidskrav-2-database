-- TASK 1 - CREATE THE DATABASE AND TABLES

-- Create the database.
CREATE DATABASE IF NOT EXISTS nettbutikk;

USE nettbutikk;

SELECT DATABASE();

-- 1. Create the tables
-- customers:
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT AUTO_INCREMENT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    registered_date DATE NOT NULL,
        PRIMARY KEY (customer_id),
        UNIQUE (email)
);

-- products:
CREATE TABLE IF NOT EXISTS products (
    product_id INT AUTO_INCREMENT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
        PRIMARY KEY (product_id)
);

-- orders:
CREATE TABLE IF NOT EXISTS orders (
    order_id INT AUTO_INCREMENT NOT NULL,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
        PRIMARY KEY (order_id),
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
        FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 2. Create the relationships. Implement the relationships in the data model using foreign keys.
-- An order must belong to an existing customer and refer to an existing product.
-- FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
-- FOREIGN KEY (product_id) REFERENCES products(product_id)


-- 3. Control the database
-- The three tables are created with the correct columns and keys.
-- The order table has two foreign keys and customer email is unique.


-- TASK 2 -  Insert SAMPLE DATA

-- 1. Insert products data
INSERT INTO products (product_id, product_name, category, price, stock)
VALUES (1, 'Laptop Pro 15', 'Computers', 12999.00, 8),
       (2, 'Wireless mouse', 'Accessories', 399.00, 45),
       (3, 'Mechanical keyboard', 'Accessories', 899.00, 22),
       (4, '27-inch monitor', 'Monitors', 3299.00, 14),
       (5, 'USB-C hub', 'Accessories', 699.00, 30),
       (6, 'HD webcam', 'Accessories', 799.00, 18),
       (7, 'Gaming headset', 'Audio', 1199.00, 16),
       (8, 'Bluetooth speaker', 'Audio', 1499.00, 12),
       (9, 'External SSD 1TB', 'Storage', 1099.00, 25),
       (10, 'Laptop stand', 'Accessories', 549.00, 35);

-- 2. Insert customer data
INSERT INTO customers (customer_id, first_name, last_name, email, city, registered_date)
VALUES (1, 'Ola', 'Nordmann', 'ola.nordmann@example.com', 'Oslo', '2025-01-15'),
       (2, 'Kari', 'Hansen', 'kari.hansen@example.com', 'Bergen', '2025-02-03'),
       (3, 'Per', 'Johansen', 'per.johansen@example.com', 'Trondheim', '2025-02-18'),
       (4, 'Anne', 'Larsen', 'anne.larsen@example.com', 'Oslo', '2025-03-01'),
       (5, 'Thomas', 'Andersen', 'thomas.andersen@example.com', 'Stavanger', '2025-03-12'),
       (6, 'Maria', 'Nilsen', 'maria.nilsen@example.com', 'Kristiansand', '2025-04-05'),
       (7, 'Erik', 'Olsen', 'erik.olsen@example.com', 'Bergen', '2025-04-21'),
       (8, 'Ingrid', 'Berg', 'ingrid.berg@example.com', 'Tromsø', '2025-05-10');

-- 3. Insert orders data
INSERT INTO orders (order_id, customer_id, product_id, quantity, order_date, status)
VALUES (1,1,1,1,'2025-06-01', 'Delivered'),
       (2,1,2,2,'2025-06-01', 'Delivered'),
       (3,2,4,1,'2025-06-03', 'Delivered'),
       (4,3,3,1,'2025-06-05', 'Delivered'),
       (5,4,5,2,'2025-06-08', 'Delivered'),
       (6,5,7,1,'2025-06-10', 'Delivered'),
       (7,6,8,1,'2025-06-12', 'Delivered'),
       (8,7,9,2,'2025-06-15', 'Delivered'),
       (9,2,2,1,'2025-07-01', 'Delivered'),
       (10,3,5,1,'2025-07-04', 'Delivered'),
       (11,4,4,2,'2025-07-06', 'Delivered'),
       (12,5,9,1,'2025-07-09', 'Delivered'),
       (13,1,9,1,'2025-08-02', 'Shipped'),
       (14,3,2,3,'2025-08-05', 'Shipped'),
       (15,5,4,1,'2025-08-08', 'Processing'),
       (16,7,5,2,'2025-08-10', 'Processing'),
       (17,6,3,1,'2025-08-12', 'Shipped'),
       (18,2,6,2,'2025-08-15', 'Processing');
