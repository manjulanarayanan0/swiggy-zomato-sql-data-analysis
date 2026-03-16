Objectives

Analyze total orders and revenue

Identify top restaurants by revenue

Find highest spending customers

Analyze monthly revenue trends

Evaluate restaurant performance by city

 Database Schema

Tables used in the project:

Customers

Restaurants

Orders

Example from your project:

CREATE TABLE Customers (
customer_id INT PRIMARY KEY,
name VARCHAR(50),
city VARCHAR(50),
signup_date DATE
);
Analysis Queries
Total Revenue
SELECT SUM(order_amount) AS total_revenue
FROM Orders
WHERE status = 'Delivered';
Top Customers
SELECT c.name,
SUM(o.order_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status='Delivered'
GROUP BY c.name
ORDER BY total_spent DESC;
Restaurant Revenue Ranking
SELECT restaurant_name,
revenue,
RANK() OVER (ORDER BY revenue DESC) AS rank_position
FROM (
SELECT r.restaurant_name,
SUM(o.order_amount) AS revenue
FROM Restaurants r
JOIN Orders o ON r.restaurant_id=o.restaurant_id
WHERE o.status='Delivered'
GROUP BY r.restaurant_name
) t;

 Key Insights

Identified top revenue generating restaurants

Found high-value customers

Analyzed revenue distribution by city

Tracked monthly revenue trends

7. Tools Used

MySQL

SQL Window Functions
