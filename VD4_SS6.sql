/* - Hướng lọc trễ : gom nhóm toàn bộ dữ liệu sau đó dùng having
   - Hướng lọc sớm : loại bỏ dữ liệu ban đầu bằng where rồi xử lý dữ liệu còn tồn tại
   - So sánh : C1 tính toán trên cả dữ liệu k cần nên k tối ưu => C2 tối ưu hơn
	Cách 1 = đúng logic nhưng cực tệ về hiệu năng
	Cách 2 = chuẩn production
*/
CREATE TABLE hotel(
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_id INT,
    total_price DECIMAL(10,2),
    status VARCHAR(20)
);

INSERT INTO hotel (hotel_id, total_price, status) VALUES
(1,3500000,'COMPLETED'),(1,4000000,'COMPLETED'),(1,3200000,'COMPLETED'),
(1,3600000,'COMPLETED'),(1,3700000,'COMPLETED'),(1,3800000,'COMPLETED'),
(1,3900000,'COMPLETED'),(1,4100000,'COMPLETED'),(1,4200000,'COMPLETED'),
(1,4300000,'COMPLETED');

INSERT INTO hotel (hotel_id, total_price, status) VALUES
(2,5000000,'COMPLETED'),(2,5200000,'COMPLETED'),
(2,5100000,'COMPLETED'),(2,5300000,'COMPLETED'),
(2,5400000,'COMPLETED');

INSERT INTO hotel (hotel_id, total_price, status) VALUES
(3,1000000,'COMPLETED'),(3,1200000,'COMPLETED'),
(3,1100000,'COMPLETED'),(3,1300000,'COMPLETED'),
(3,1400000,'COMPLETED'),(3,1500000,'COMPLETED');

INSERT INTO hotel (hotel_id, total_price, status) VALUES
(4,4000000,'CANCELLED'),(4,4200000,'CANCELLED'),
(4,4300000,'CANCELLED'),(4,4400000,'CANCELLED'),
(4,4500000,'CANCELLED');

SELECT hotel_id
FROM hotel
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50 AND AVG(total_price) > 3000000;