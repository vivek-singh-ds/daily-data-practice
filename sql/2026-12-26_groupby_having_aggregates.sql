-- Uses the same orders table created on Day 2 (2026-12-23):
-- (order_id, customer_name, city, category, amount, order_date)


DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_name TEXT,
    city TEXT,
    category TEXT,
    amount REAL,
    order_date TEXT
);

INSERT INTO orders (order_id, customer_name, city, category, amount, order_date) VALUES
(1, 'Amit', 'Pune', 'Electronics', 1200.00, '2026-12-20'),
(2, 'Neha', 'Mumbai', 'Accessories', 850.00, '2026-12-21'),
(3, 'Riya', 'Delhi', 'Electronics', 2500.00, '2026-12-22'),
(4, 'Kabir', 'Pune', 'Accessories', 950.00, '2026-12-23'),
(5, 'Amit', 'Pune', 'Office', 600.00, '2026-12-24');


-- 1. Count total orders and calculate total revenue per city (COUNT + SUM + GROUP BY)
SELECT city,
       COUNT(*) AS total_orders,
       SUM(amount) AS total_revenue
FROM orders
GROUP BY city
ORDER BY total_revenue DESC;

-- 2. Find average order amount per category, rounded to 2 decimals (AVG + GROUP BY)
SELECT category,
       ROUND(AVG(amount), 2) AS avg_order_amount
FROM orders
GROUP BY category
ORDER BY avg_order_amount DESC;

-- 3. Keep only cities with 2 or more orders (GROUP BY + HAVING)
SELECT city,
       COUNT(*) AS total_orders
FROM orders
GROUP BY city
HAVING COUNT(*) >= 2;

-- 4. Total spend per customer where total spend is at least 1500 (SUM + HAVING)
SELECT customer_name,
       SUM(amount) AS total_spent
FROM orders
GROUP BY customer_name
HAVING SUM(amount) >= 1500
ORDER BY total_spent DESC;

-- 5. Revenue by city and category for orders of 800 or more (WHERE + GROUP BY + HAVING)
SELECT city,
       category,
       COUNT(*) AS order_count,
       SUM(amount) AS category_revenue
FROM orders
WHERE amount >= 800
GROUP BY city, category
HAVING SUM(amount) >= 1000
ORDER BY category_revenue DESC;
