- Practice set for daily-data-practice repository

-- 1. Create a simple orders table
CREATE TABLE orders (
    order_id INT,
    customer VARCHAR(50),
    city VARCHAR(50),
    amount DECIMAL(10, 2),
    status VARCHAR(20)
);

-- 2. Insert sample rows
INSERT INTO orders (order_id, customer, city, amount, status) VALUES
    (101, 'Amit', 'Pune', 1200.00, 'Paid'),
    (102, 'Neha', 'Mumbai', 850.00, 'Paid'),
    (103, 'Riya', 'Delhi', 600.00, 'Paid'),
    (104, 'Kabir', 'Pune', 950.00, 'Cancelled'),
    (105, 'Sana', 'Nagpur', 1400.00, 'Paid'),
    (106, 'Rohan', 'Pune', 700.00, 'Paid');

-- 3. Show only Paid orders sorted from highest to lowest amount
SELECT order_id, customer, city, amount
FROM orders
WHERE status = 'Paid'
ORDER BY amount DESC;

-- 4. Find total Paid orders and revenue per city
SELECT
    city,
    COUNT(*) AS paid_orders,
    SUM(amount) AS total_revenue
FROM orders
WHERE status = 'Paid'
GROUP BY city
ORDER BY total_revenue DESC;

-- 5. Keep only cities where total Paid revenue is 1000 or more
SELECT
    city,
    SUM(amount) AS total_revenue
FROM orders
WHERE status = 'Paid'
GROUP BY city
HAVING SUM(amount) >= 1000;

-- 6. Number Paid orders from highest amount to lowest using ROW_NUMBER()
SELECT
    ROW_NUMBER() OVER (ORDER BY amount DESC) AS amount_rank,
    order_id,
    customer,
    city,
    amount
FROM orders
WHERE status = 'Paid';
