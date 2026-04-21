CREATE DATABASE CNTT6_SESSION6;
USE CNTT6_SESSION6;

CREATE TABLE Categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    category_description TEXT
);

CREATE TABLE Products (
	product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL UNIQUE,
    price DECIMAL(10,2) NOT NULL,
    category_id INT
);

INSERT INTO Categories(category_name,category_description)
VALUES ('Quần áo nữ','Danh mục quần áo nữ'),
	   ('Quần áo nam','Danh mục quần áo nam'),
       ('Trang sức','Danh mục trang sức'),
       ('Phụ kiện điện thoại','Danh mục phụ kiện điện thoại'),
       ('Điện thoại di động','Danh mục điện thoại di động');

INSERT INTO Products (product_name,price,category_id)
VALUES ('iPhone 14 pro max', 15000, 5),
	   ('iPhone 13 pro max', 12000, 5),
       ('Nhẫn kim cương', 30000, 3),
       ('Tai nghe không dây', 11000, 4),
       ('Bộ vest nam', 15000, 2),
       ('Áo dài', 17000, 1),
       ('Áo hoodie nữ', 350000, 1),
       ('Vàng thỏi', 280000, 3),
       ('Quần kaki đen nam', 320000, 2),
       ('Quần short thể thao', 200000, 2);


-- SUM, COUNT, MIN, MAX, AVG
-- SUM : Tính tổng tất cả số tiền của toàn bộ sản phâmr trong bảng products
SELECT sum(price) AS total_price FROM Products;

-- COUNT : Tính tổng số lượng tất cả các sản phẩm
SELECT count(product_id) AS total_product FROM Products;

-- MIN, MAX : Tìm ra sản phẩm có giá nhỏ nhất và lớn nhất
SELECT min(price), max(price) FROM Products;

-- AVG : Tính trung bình giá tất cả sản phẩm
SELECT AVG (price) FROM Products;

-- Nhóm tất cả các sản phẩm có chung danh mục lại với nhau
-- Lấy tổng tiền của tất cả các sản phẩm có chung danh mục
SELECT category_id, sum(price)
FROM Products 
GROUP BY category_id;

-- Sau khi đã nhóm các sp có cùng danh mục và lấy ra tổng tiền của chúng 
-- Lọc ra những danh mục có tổng tiền > 15000
SELECT category_id, sum(price)
FROM Products
GROUP BY category_id
HAVING sum(price) > 15000;

-- INNER JOIN : Lấy ra danh sách sp và danh mục của chúng có cùng điểm chung
SELECT p.product_id, p.product_name, p.price,p.category_id,
	   c.category_name, c.category_description
FROM Products p
INNER JOIN Categories c -- Xác định bảng cần join 
ON p.category_id = c.category_id; -- Điều kiện & điểm chung giữa 2 bảng 

-- LEFT JOIN : Lấy ra tất cả các sản phẩm trong kho kể cả những sp chưa được gán danh mục
SELECT p.product_id, p.product_name, p.price,p.category_id,
	   c.category_name, c.category_description
FROM Products p
LEFT JOIN Categories c
ON p.category_id = c.category_id; -- Điều kiện & điểm chung giữa 2 bảng 

-- RIGHT JOIN : Xem danh sách tất cả các danh mục hiện có, để biết danh mục nào đang 'trống'
SELECT p.product_id, p.product_name, p.price,p.category_id,
	   c.category_name, c.category_description
FROM Products p
RIGHT JOIN Categories c
ON p.category_id = c.category_id; -- Điều kiện & điểm chung giữa 2 bảng 







