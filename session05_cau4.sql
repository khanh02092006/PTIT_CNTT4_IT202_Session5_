DROP DATABASE IF EXISTS cau4;
CREATE DATABASE cau4;
USE cau4;

CREATE TABLE Product (
    product_id INT PRIMARY KEY, -- không trùng, không null
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0),
    status ENUM('đang bán','ngừng bán')
);

ALTER TABLE Product
ADD COLUMN sold_quantity INT NOT NULL CHECK (sold_quantity >= 0);
INSERT INTO Product (product_id, product_name, price, stock, status, sold_quantity) VALUES
(1, 'Laptop Dell', 15000000, 10, 'đang bán', 120),
(2, 'Chuột Logitech', 30000, 50, 'đang bán', 300),
(3, 'Bàn phím cơ', 12000, 20, 'đang bán', 180),
(4, 'Màn hình LG', 3500000, 5, 'đang bán', 90);
SELECT *
FROM Product
ORDER BY sold_quantity DESC
LIMIT 10;
SELECT *
FROM Product
ORDER BY sold_quantity DESC
LIMIT 5 OFFSET 10;
SELECT *
FROM Product
WHERE price < 2000000
ORDER BY sold_quantity DESC;
