create database restaurant;
use restaurant;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);
CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    city VARCHAR(50),
    cuisine VARCHAR(50),
    rating DECIMAL(2,1)
);
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_date DATE,
    order_amount DECIMAL(10,2),
    delivery_time INT, 
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);
INSERT INTO Customers (customer_id, name, city, signup_date) VALUES
(1, 'Manjula', 'Chennai', '2023-01-15'),
(2, 'Sathiya', 'Bangalore', '2023-02-20'),
(3, 'Srinith', 'Mumbai', '2023-03-05'),
(4, 'Balaji', 'Hyderabad', '2023-03-18'),
(5, 'Sneha', 'Delhi', '2023-04-10'),
(6, 'Rahul', 'Chennai', '2023-05-12'),
(7, 'Divya', 'Bangalore', '2023-06-01'),
(8, 'Vikram', 'Mumbai', '2023-06-25'),
(9, 'Anjali', 'Hyderabad', '2023-07-14'),
(10, 'Suresh', 'Delhi', '2023-08-03');
INSERT INTO Restaurants (restaurant_id, restaurant_name, city, cuisine, rating) VALUES
(1, 'A2B Veg Restaurant', 'Chennai', 'South Indian', 4.3),
(2, 'Hotel Saravana Bhavan', 'Chennai', 'South Indian', 4.5),
(3, 'Empire Restaurant', 'Bangalore', 'North Indian', 4.2),
(4, 'Meghana Foods', 'Bangalore', 'Biryani', 4.6),
(5, 'Leopold Cafe', 'Mumbai', 'Continental', 4.1),
(6, 'Trishna', 'Mumbai', 'Seafood', 4.4),
(7, 'Paradise Biryani', 'Hyderabad', 'Biryani', 4.7),
(8, 'Bawarchi', 'Hyderabad', 'North Indian', 4.3),
(9, 'Karim''s', 'Delhi', 'Mughlai', 4.5),
(10, 'Haldiram''s', 'Delhi', 'North Indian', 4.2);
INSERT INTO Orders (order_id, customer_id, restaurant_id, order_date, order_amount, delivery_time, status) VALUES
(1001, 1, 1, '2024-01-05', 450.00, 30, 'Delivered'),
(1002, 2, 2, '2024-01-06', 650.00, 40, 'Delivered'),
(1003, 3, 3, '2024-01-07', 550.00, 35, 'Delivered'),
(1004, 4, 4, '2024-01-08', 400.00, 25, 'Cancelled'),
(1005, 5, 5, '2024-01-09', 750.00, 45, 'Delivered'),
(1006, 6, 6, '2024-01-10', 300.00, 20, 'Delivered'),
(1007, 7, 7, '2024-01-11', 900.00, 50, 'Delivered'),
(1008, 8, 8, '2024-01-12', 1200.00, 55, 'Delivered'),
(1009, 9, 9, '2024-01-13', 650.00, 38, 'Cancelled'),
(1010, 10, 10, '2024-01-14', 500.00, 28, 'Delivered');
SELECT SUM(order_amount) AS total_revenue
FROM Orders
WHERE status = 'Delivered';
SELECT COUNT(*) AS total_orders
FROM Orders;
SELECT MONTH(order_date) AS month,
       SUM(order_amount) AS revenue
FROM Orders
WHERE status='Delivered'
GROUP BY MONTH(order_date)
ORDER BY month;
SELECT c.name,
       SUM(o.order_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
WHERE o.status='Delivered'
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 5;
SELECT r.restaurant_name,
       COUNT(o.order_id) AS total_orders
FROM Restaurants r
JOIN Orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_name
ORDER BY total_orders DESC;
SELECT r.restaurant_name,
       SUM(o.order_amount) AS revenue
FROM Restaurants r
JOIN Orders o ON r.restaurant_id = o.restaurant_id
WHERE o.status='Delivered'
GROUP BY r.restaurant_name
ORDER BY revenue DESC;

 SELECT r.city,
       SUM(o.order_amount) AS revenue
FROM Orders o
JOIN Restaurants r ON o.restaurant_id = r.restaurant_id
WHERE o.status='Delivered'
GROUP BY r.city;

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

SELECT c.customer_id, c.name
FROM Customers c
LEFT JOIN Orders o 
ON c.customer_id=o.customer_id 
AND o.order_date >= CURDATE() - INTERVAL 30 DAY
WHERE o.order_id IS NULL;
