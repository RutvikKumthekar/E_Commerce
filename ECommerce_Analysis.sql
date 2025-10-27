USE E_Commerce_db;
-- 1. Show customers from Mumbai
SELECT * FROM Customers 
WHERE city = 'Mumbai';

-- 2. Show products priced above ₹1000
SELECT * FROM Products 
WHERE price > 1000;

-- 3. Show orders that are completed
SELECT * FROM Orders 
WHERE status = 'Completed';

-- 4. Show payments that are pending
SELECT * FROM Payments 
WHERE payment_status = 'Pending';

-- 5. Count total customers
SELECT COUNT(*) AS total_customers 
FROM Customers;

-- 6. Find average product price
SELECT AVG(price) AS avg_price 
FROM Products;

-- 7. Find total revenue from all orders
SELECT SUM(total_amount) AS total_sales 
FROM Orders;

-- 8. Find highest product price
SELECT MAX(price) AS highest_price 
FROM Products;

-- 9. Total sales per customer
SELECT c.first_name, SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.first_name;

-- 10. Total quantity sold per product
SELECT p.product_name, SUM(od.quantity) AS total_sold
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY p.product_name;

-- 11.Product Sales Report
SELECT p.product_name, SUM(od.quantity) AS total_sold
FROM Products p
JOIN Order_Details od ON p.product_id = od.product_id
GROUP BY p.product_name;

-- 12.Orders with Payment Details
SELECT o.order_id, c.first_name, o.status, p.payment_method, p.amount, p.payment_status
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Payments p ON o.order_id = p.order_id;

-- 13.Create a Sales View
CREATE VIEW Sales_Report AS
SELECT o.order_id, c.first_name, pr.product_name, od.quantity, od.subtotal, p.payment_method
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Order_Details od ON o.order_id = od.order_id
JOIN Products pr ON od.product_id = pr.product_id
JOIN Payments p ON o.order_id = p.order_id;