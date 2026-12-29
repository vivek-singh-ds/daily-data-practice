-- Practice set for daily-data-practice repository (PostgreSQL syntax)

-- Setup: Related customers and orders tables
CREATE TABLE IF NOT EXISTS customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS customer_orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    amount NUMERIC(10, 2) NOT NULL,
    order_date DATE NOT NULL
);

INSERT INTO customers (customer_id, customer_name, city) VALUES
    (1, 'Amit', 'Pune'),
    (2, 'Neha', 'Mumbai'),
    (3, 'Riya', 'Delhi'),
    (4, 'Kabir', 'Pune'),
    (5, 'Sana', 'Nagpur')
ON CONFLICT (customer_id) DO NOTHING;

INSERT INTO customer_orders (order_id, customer_id, amount, order_date) VALUES
    (101, 1, 1200.00, '2026-12-24'),
    (102, 2, 850.00, '2026-12-25'),
    (103, 1, 950.00, '2026-12-26'),
    (104, 3, 2500.00, '2026-12-27'),
    (105, 4, 600.00, '2026-12-28')
ON CONFLICT (order_id) DO NOTHING;

-- 1. Match every order with its customer name and city (INNER JOIN)
SELECT
    o.order_id,
    c.customer_name,
    c.city,
    o.amount
FROM customer_orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
ORDER BY o.order_id;

-- 2. Show all customers, including those with no orders yet (LEFT JOIN)
SELECT
    c.customer_name,
    c.city,
    o.order_id,
    o.amount
FROM customers AS c
LEFT JOIN customer_orders AS o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id, o.order_id;

-- 3. Find customers who have never placed an order (LEFT JOIN + IS NULL)
SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers AS c
LEFT JOIN customer_orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- 4. Total spend per customer, showing 0 for customers without orders (LEFT JOIN + COALESCE)
SELECT
    c.customer_name,
    c.city,
    COUNT(o.order_id) AS order_count,
    COALESCE(SUM(o.amount), 0) AS total_spent
FROM customers AS c
LEFT JOIN customer_orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name, c.city
ORDER BY total_spent DESC;

-- 5. Total revenue by city for orders of 900 or more (INNER JOIN + WHERE + GROUP BY)
SELECT
    c.city,
    COUNT(o.order_id) AS qualifying_orders,
    SUM(o.amount) AS total_revenue
FROM customer_orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
WHERE o.amount >= 900
GROUP BY c.city
ORDER BY total_revenue DESC;
