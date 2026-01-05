DROP DATABASE IF EXISTS cau1;
CREATE DATABASE cau1;
USE cau1;
create table Product(
product_id int PRIMARY key ,-- không được trùng không được null dùng định danh suy nhât mỗi sản phầm 
product_name varchar(255) not null, -- bắt buộc phải có tên không được để trống 
price DECIMAL (10,2) not null check(price >=0),
stock  int not null check(stock >=0),
status  enum('đang bán','ngừng bán')
);
INSERT INTO Product (product_id, product_name, price, stock, status) VALUES
(1, 'Laptop Dell', 15000000, 10, 'đang bán'),
(2, 'Chuột Logitech', 30000, 50, 'đang bán'),
(3, 'Bàn phím cơ', 12000, 20, 'đang bán'),
(4, 'Màn hình LG', 3500000, 5, 'đang bán');
SELECT * 
FROM Product;

SELECT *
from Product
where price> 1000000;
select * from Product 
where status ='đang bán'
order by price ASC;
