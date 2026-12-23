- Sample table setup (run once if testing locally)
CREATE TABLE orders (
    order_id INT,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    category VARCHAR(50),
    amount INT,
    order_date DATE
);

INSERT INTO orders VALUES
(101, 'Amit', 'Pune', 'Electronics', 1200, '2026-12-10'),
(102, 'Neha', 'Mumbai', 'Books', 850, '2026-12-11'),
(103, 'Amit', 'Pune', 'Books', 600, '2026-12-12'),
(104, 'Riya', 'Delhi', 'Electronics', 2500, '2026-12-14'),
(105, 'Kabir', 'Pune', 'Clothing', 950, '2026-12-15'),
(106, 'Neha', 'Mumbai', 'Electronics', 1800, '2026-12-18');

-- 1. List all unique cities where orders were placed (DISTINCT)
SELECT DISTINCT city
FROM orders
ORDER BY city;

-- 2. Find all orders from Pune worth 900 or more (WHERE)
SELECT order_id, customer_name, amount
FROM orders
WHERE city = 'Pune' AND amount >= 900;

-- 3. Sort all orders from highest to lowest amount (ORDER BY)
SELECT order_id, customer_name, category, amount
FROM orders
ORDER BY amount DESC;

-- 4. Get the top 3 highest-value orders (ORDER BY + LIMIT)
SELECT order_id, customer_name, city, amount
FROM orders
ORDER BY amount DESC
LIMIT 3;

-- 5. Find the 2 most recent Electronics orders (WHERE + ORDER BY + LIMIT)
SELECT order_id, customer_name, amount, order_date
FROM orders
WHERE category = 'Electronics'
ORDER BY order_date DESC
LIMIT 2;
