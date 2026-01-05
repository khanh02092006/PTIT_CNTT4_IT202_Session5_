DROP DATABASE IF EXISTS cau2;
CREATE DATABASE cau2;
USE cau2;
create table customers(
customer_id INT PRIMARY KEY,               -- mã khách hàng (khK)
    full_name VARCHAR(255) NOT NULL,            -- tên khách hàng
    email VARCHAR(255) UNIQUE NOT NULL,         -- email không trùng Không cho phép trùng giá trị Mỗi email chỉ được xuất hiện 1 lần trong bảng
    city VARCHAR(255) NOT NULL,                 -- thành phố
    status ENUM('active', 'inactive') NOT NULL  -- trạng thái tài khoản
);
INSERT INTO customers (customer_id, full_name, email, city, status) VALUES
(1, 'Nguyễn Văn An', 'an@gmail.com', 'TP.HCM', 'active'),
(2, 'Trần Thị Bình', 'binh@gmail.com', 'Hà Nội', 'active'),
(3, 'Lê Minh Châu', 'chau@gmail.com', 'TP.HCM', 'inactive'),
(4, 'Phạm Quốc Dũng', 'dung@gmail.com', 'Hà Nội', 'active');
SELECT * 
FROM customers;
select * 
from customers
where city='TP.HCM';
select *
from customers 
where city ='Hà Nội' and status='active';
select *
from customers
order by full_name ASC;