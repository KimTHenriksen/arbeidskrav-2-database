-- TASK 3 - SELECT AND EXPLORATION OF DATA


-- 1. Product overview:
SELECT product_name, category, price, stock
FROM products
WHERE stock >= 10
  AND price > 750
ORDER BY price DESC;


-- 2. Customers in selected cities:
SELECT customer_id, first_name, last_name, city
FROM customers
WHERE city IN ('Oslo', 'Bergen', 'Trondheim')
ORDER BY city, last_name;


-- 3. Orders over a period
SELECT order_id, order_date, quantity, status
FROM orders
WHERE order_date > '2025-06-30'
    AND order_date < '2025-08-01'
ORDER BY order_date ASC;


-- 4. Complete order overview:
SELECT orders.order_id,
       customers.first_name,
       customers.last_name,
       products.product_name,
       orders.quantity,
       products.price,
       orders.order_date,
       orders.status
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN products ON orders.product_id = products.product_id;

-- I use JOIN to get the correct customer and product for each order.


-- 5. Calculated value:
-- Add new column total_price (products.price * orders.quantity)
SELECT orders.order_id,
       customers.first_name,
       customers.last_name,
       products.product_name,
       orders.quantity,
       products.price,
       products.price * orders.quantity AS total_price,
       orders.order_date,
       orders.status
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN products ON orders.product_id = products.product_id
ORDER BY total_price DESC;


-- 6. Orders with high value:
SELECT customers.first_name,
       customers.last_name,
       products.product_name,
       orders.quantity,
       products.price,
       products.price * orders.quantity AS total_price
FROM orders
JOIN customers ON orders.customer_id = customers.customer_id
JOIN products ON orders.product_id = products.product_id
WHERE products.price * orders.quantity > 2000;

-- total_price calculates price * quantity.
-- WHERE only shows orders with a total price over 2000.


-- 7. Orders by status:
SELECT status, COUNT(*) AS count_order_status
FROM orders
GROUP BY status;


-- 8. Average price per category:
SELECT category,
       AVG(price) AS avg_price
FROM products
GROUP BY category
ORDER BY avg_price DESC;


-- 9. Orders by customer
SELECT customers.customer_id,
       customers.first_name,
       customers.last_name,
       COUNT(orders.order_id) AS order_by_customer
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id,
         customers.first_name,
         customers.last_name
ORDER BY order_by_customer DESC;


-- 10. Number of products sold:
SELECT products.product_name,
       COALESCE(SUM(orders.quantity), 0) AS total_quantity
FROM products
LEFT JOIN orders ON products.product_id = orders.product_id
GROUP BY products.product_id, products.product_name;

-- Use COALESCE to show 0 instead of NULL


-- 11. Calculated value per product:
SELECT products.product_name,
       COALESCE(SUM(orders.quantity), 0) AS total_ordered_quantity,
       COALESCE(SUM(products.price * orders.quantity), 0) AS total_value)
FROM products
LEFT JOIN orders ON products.product_id = orders.product_id
GROUP BY products.product_id, products.product_name
ORDER BY total_value DESC;

-- Use COALESCE to show 0 instead of NULL
-- SUM calculates the total quantity and value for each product


-- 12. Customers with multiple orders:
SELECT customers.customer_id,
       customers.first_name,
       customers.last_name,
       COUNT(orders.order_id) AS order_by_customer
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id,
         customers.first_name,
         customers.last_name
HAVING order_by_customer > 1;

-- Use HAVING to filter customers with more than one order


-- 13. Customers without orders:
SELECT customers.customer_id,
       customers.first_name,
       customers.last_name
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id
WHERE orders.customer_id is NULL;

-- LEFT JOIN and IS NULL to find customers without orders.


-- 14. Products without orders:
SELECT products.product_id,
       products.product_name
FROM products
LEFT JOIN orders ON products.product_id = orders.product_id
WHERE orders.product_id IS NULL;


-- 15. Exploration task:
SELECT customers.first_name,
       customers.last_name,
       SUM(products.price * orders.quantity) AS total_value
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
JOIN products ON orders.product_id = products.product_id
GROUP BY customers.customer_id,
         customers.first_name,
         customers.last_name
ORDER BY total_value DESC
LIMIT 1;

-- Use JOIN to connect customers, products and orders.
-- SUM calculates the total order value for each customer.
-- ORDER BY and LIMIT 1 show the customer with highest value.


-- TASK 4 INSERT, UPDATE, DELETE AND TRANSACTIONS

--1. Register a new customer
INSERT INTO customers (first_name,last_name,email,city, registered_date)
VALUES ('Henrik',
        'Solberg',
        'henrik.solberg@example.com',
        'Lillehammer',
        '2026-10-22');

-- Check the new customer:
SELECT first_name, last_name, city, email, registred_date
FROM customers
WHERE email = 'henrik.solberg@example.com';

-- Use WHERE because the email is unique for each customer


-- 2. Register several products
INSERT INTO products (product_name, category, price, stock)
VALUES ('USB-C cable', 'Accessories', 199, 50),
       ('Docking station', 'Accessories', 1899, 12),
       ('External SSD 2TB', 'Storage', 1999, 8);

-- Check the products:
-- Use IN to find the new products
SELECT product_name, category, price, stock
FROM products
WHERE product_name IN ('USB-C cable', 'Docking station', 'External SSD 2TB');


-- 3. Register new orders
-- customer_id is 9:
SELECT customer_id
FROM customers
WHERE email = 'henrik.solberg@example.com'

-- product_id is:
-- USB-C cable: 11
-- Docking station: 12
-- External SSD 2Tb: 13
SELECT product_name, product_id
FROM products
WHERE product_name IN ('Docking station', 'USB-C cable', 'External SSD 2TB');

-- Register new orders
INSERT INTO orders (customer_id, product_id, quantity, order_date, status)
VALUES (9, 11, 2, '2026-10-23', 'Processing'),
       (9, 12, 1, '2026-10-23', 'Processing'),
       (9, 13, 1, '2026-10-23', 'Processing');

-- Check the new orders:
SELECT customers.first_name,
       customers.last_name,
       products.product_name,
       orders.quantity
FROM orders
INNER JOIN customers ON orders.customer_id = customers.customer_id
INNER JOIN products ON orders.product_id = products.product_id
WHERE orders.customer_id = 9;


-- 4. Price change
-- Find the products in Accessories and show the planned price change:
SELECT product_name,
       category,
       price,
       price * 1.08 AS new_price
FROM products
WHERE category = 'Accessories';

-- New price, using UPDATE:
UPDATE products
SET price = price * 1.08
WHERE category = 'Accessories';

-- Check the new prices:
SELECT product_name,
       category,
       price
FROM products
WHERE category = 'Accessories';


-- 5. Refill stock
-- Find the products with less than 15 in stock and show planned stock:
SELECT product_name,
       stock,
       stock + 20 AS new_stock
FROM products
WHERE stock < 15;

-- Refill stock with 20 units, using UPDATE:
UPDATE products
SET stock = stock + 20
WHERE stock < 15;

-- Check the new stock:
SELECT product_name,
       stock
FROM products
WHERE product_name IN ('Laptop Pro 15', '27-inch monitor', 'Bluetooth speaker', 'Docking station', 'External SSD 2TB');


-- 6. Change several values
-- Find the product and product_id:
SELECT product_name,
       price,
       product_id,
       stock
FROM products
WHERE product_name = 'Gaming headset';

-- Update price on Gaming headset and increase stock with 10 units:
UPDATE products
SET stock = stock + 10,
    price = price * 1.15
WHERE product_id = 7;

-- Check the new price and stock for Gaming headset:
SELECT product_name, price, stock
FROM products
WHERE product_id = 7;


-- 7. Update order status
-- Find the products with status "Shipped", registered before 10. August 2025.
SELECT order_id, order_date, status
FROM orders
WHERE status = 'Shipped'
    AND order_date < '2025-08-10';

-- Update status:
UPDATE orders
SET status = 'Delivered'
WHERE status = 'Shipped'
    AND order_date < '2025-08-10;'

-- Check the updated status for order_id 13 and 14:
SELECT order_id, order_date, status
FROM orders
WHERE order_id IN (13, 14);


-- 8. Create and delete test data
-- Create test customer:
INSERT INTO customers(first_name, last_name, email, city, registered_date)
VALUES ('Charlie', 'Test', 'charlie@test.com', 'Bergen', '2026-10-29');

-- Check customer
SELECT *
FROM customers
WHERE email = 'charlie@test.com';
-- customer_id 10

-- Create test product
INSERT INTO products (product_name, category, price, stock)
VALUES ('USB Hub', 'Accessories', 149.00, 10);

-- Check test product
SELECT *
FROM products
WHERE product_name = 'USB Hub';
-- product_id 14

-- Create test order
INSERT INTO orders (customer_id, product_id, quantity, order_date, status)
VALUES (10, 14, 1, '2026-11-06', 'Processing');

-- Check test order
SELECT *
FROM orders
WHERE customer_id = 10
	AND product_id = 14;
-- order_id 22

-- Delete test order
DELETE FROM orders
WHERE order_id = 22;

-- Delete test product
DELETE FROM products
WHERE product_id = 14;

-- Delete test customer
DELETE FROM customers
WHERE customer_id = 10;

-- Check deleted test data
SELECT *
FROM orders
WHERE order_id = 22;

SELECT *
FROM products
WHERE product_id = 14;

SELECT *
FROM customers
WHERE customer_id = 10;
-- Delete the order first because it is linked to the customer and product.
-- Then delete the product and customer to avoid problems with foreign keys.


-- 9. Use a transaction
-- Check stock for product_id 11, USB-C cable, before transaction
SELECT product_id, product_name, stock
FROM products
WHERE product_id = 11;
-- stock: 50

-- Start transaction
START TRANSACTION;

-- Create new order for customer_id 9
INSERT INTO orders (customer_id, product_id, quantity, order_date, status)
VALUES (9, 11, 2, '2026-11-06', 'Processing');

-- Update stock
UPDATE products
SET stock = stock - 2
WHERE product_id = 11
  AND stock >= 2;

-- check stock before commit (48)
SELECT product_id, product_name, stock
FROM products
WHERE product_id = 11;

-- check order before commit, new order: order_id 23
SELECT *
FROM orders
WHERE customer_id = 9
  AND product_id = 11
  AND order_date = '2026-11-06';
-- order OK

COMMIT;

-- ROLLBACK would undo both changes if something went wrong before COMMIT.
-- Transactions are useful because the order and stock update belong together.
