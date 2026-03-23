-- Q1:
SELECT c.name, SUM(p.price * oi.quantity) AS total_value
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
WHERE c.city = 'Mumbai'
GROUP BY c.name;

-- Q2:
SELECT p.product_name, SUM(oi.quantity) AS total_qty
FROM Products p
JOIN OrderItems oi ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_qty DESC
LIMIT 3;

-- Q3:
SELECT r.rep_name, COUNT(DISTINCT o.customer_id) AS customers
FROM SalesReps r
JOIN Orders o ON r.rep_id = o.rep_id
GROUP BY r.rep_name;

-- Q4:
SELECT o.order_id, SUM(p.price * oi.quantity) AS total
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id
GROUP BY o.order_id
HAVING total > 10000
ORDER BY total DESC;

-- Q5:
SELECT p.product_name
FROM Products p
LEFT JOIN OrderItems oi ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;