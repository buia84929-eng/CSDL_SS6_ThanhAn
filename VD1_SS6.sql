CREATE DATABASE Session06;
USE Session06;

CREATE TABLE Bookings(
	booking_id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR (100),
    total_price DECIMAL (18,2),
    status VARCHAR(20)
);

INSERT INTO Bookings (city, total_price, status) VALUES
('Đà Nẵng', 2000000000, 'COMPLETED'),
('Đà Nẵng', 3000000000, 'COMPLETED'),
('Nha Trang', 1000000000, 'COMPLETED'),
('Nha Trang', 2000000000, 'COMPLETED'),
('Huế', 0, 'COMPLETED'),
('Hà Nội', 5000000000, 'PENDING'),
('Sài Gòn', 1500000000, 'COMPLETED'),
('Sài Gòn', 500000000, 'CANCELLED'),
('Đà Lạt', 500000000, 'COMPLETED');

SELECT city, SUM(total_price) AS revenue
FROM Bookings 
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;

-- hàm sum(total_price) chưa được nhóm khi sử dụng ở câu lệnh where  nên không tồn tại
-- cách dùng đúng :
SELECT city, SUM(total_price) AS revenue
FROM Bookings 
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;


