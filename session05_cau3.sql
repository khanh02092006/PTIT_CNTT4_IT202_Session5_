DROP DATABASE IF EXISTS cau3;
CREATE DATABASE cau3;
USE cau3;
CREATE TABLE orders (
order_id int primary key ,
customer_id  int not null,
total_amount  DECIMAL(10,2) not null check (total_amount >=0),
order_date date not null ,
status ENUM('pending', 'completed', 'cancelled') NOT NULL
);
INSERT INTO orders (order_id, customer_id, total_amount, order_date, status) VALUES
(1, 101, 3200000, '2024-10-01', 'completed'),
(2, 102, 7800000, '2024-10-03', 'completed'),
(3, 103, 1500000, '2024-10-05', 'pending'),
(4, 101, 9200000, '2024-10-07', 'completed'),
(5, 104, 4300000, '2024-10-08', 'cancelled'),
(6, 105, 11000000, '2024-10-09', 'completed');

select *
from orders;
select *
from orders 
where total_amount > 5000000;
select * 
from orders
order by order_date desc
limit 5 ;-- 5 dòng đầu tiên ;
select *
from orders 
where status='completed' 
order by total_amount desc;

