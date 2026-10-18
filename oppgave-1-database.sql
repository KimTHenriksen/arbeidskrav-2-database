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