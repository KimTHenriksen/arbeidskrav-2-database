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