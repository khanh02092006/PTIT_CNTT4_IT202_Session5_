DROP DATABASE IF EXISTS cau5;
CREATE DATABASE cau5;
USE cau5;
DROP DATABASE IF EXISTS cau_orders_page;
CREATE DATABASE cau_orders_page;
USE cau_orders_page;
CREATE TABLE orders (
    order_id INT PRIMARY KEY,                             
    customer_id INT NOT NULL,                  
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    order_date DATE NOT NULL, 
    status ENUM('pending', 'completed', 'cancelled') NOT NULL
);
INSERT INTO orders (order_id, customer_id, total_amount, order_date, status) VALUES
(1, 101, 3000000, '2024-10-01', 'completed'),
(2, 102, 7000000, '2024-10-02', 'pending'),
(3, 103, 1500000, '2024-10-03', 'completed'),
(4, 104, 9000000, '2024-10-04', 'completed'),
(5, 105, 2500000, '2024-10-05', 'pending'),
(6, 106, 8200000, '2024-10-06', 'completed'),
(7, 107, 1200000, '2024-10-07', 'completed'),
(8, 108, 4300000, '2024-10-08', 'pending'),
(9, 109, 5600000, '2024-10-09', 'completed'),
(10, 110, 2100000, '2024-10-10', 'pending'),
(11, 111, 9900000, '2024-10-11', 'completed'),
(12, 112, 1800000, '2024-10-12', 'completed'),
(13, 113, 3600000, '2024-10-13', 'cancelled'),
(14, 114, 4700000, '2024-10-14', 'completed'),
(15, 115, 6100000, '2024-10-15', 'pending');
SELECT *
FROM orders
WHERE status != 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 0;
SELECT *
FROM orders
WHERE status != 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 5;
SELECT *
FROM orders
WHERE status != 'cancelled'
ORDER BY order_date DESC
LIMIT 5 OFFSET 10;
