/* Data & flow :
Users (1) 
   JOIN (user_id)
Bookings (N)
   JOIN (hotel_id)
Hotels (1)   
FILTER (status)
GROUP BY   
(SUM)   
HAVING   
ORDER BY
	- Quy trình chống bẫy : lọc dữ liệu từ where, sau đó nhóm bằng group by ,
    dùng having để lọc theo điều kiện khi đã nhóm, rồi kiểm soát dữ liệu âm, sau đó
    dùng order by để kiểm tra
    
*/
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE hotel_catalog (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(100),
    star_rating INT
);

CREATE TABLE hotel_reservations (
    reservation_id INT PRIMARY KEY,
    customer_id INT,
    hotel_id INT,
    booking_status VARCHAR(20),
    amount_paid INT
);

INSERT INTO customers VALUES
(1, 'An'),
(2, 'Bình'),
(3, 'Chi'),
(4, 'Dũng');

INSERT INTO hotel_catalog VALUES
(101, 'Ocean View', 3),
(102, 'City Center', 4),
(103, 'Royal Palace', 5),
(104, 'Sky Luxury', 5);

INSERT INTO hotel_reservations VALUES
(1, 1, 101, 'COMPLETED', 10000000),
(2, 1, 102, 'COMPLETED', 20000000),
(3, 1, 103, 'COMPLETED', 30000000),
(4, 1, 103, 'COMPLETED', -2000000), 
(5, 2, 102, 'COMPLETED', 15000000),
(6, 2, 102, 'CANCELLED', 99999999),
(7, 2, 103, 'COMPLETED', 40000000),
(8, 3, 103, 'COMPLETED', 60000000),
(9, 3, 103, 'COMPLETED', 10000000),
(10, 3, 104, 'COMPLETED', 70000000),
(11, 4, 101, 'COMPLETED', 5000000),
(12, 4, 102, 'COMPLETED', 7000000),
(13, 4, 104, 'COMPLETED', 8000000);

SELECT 
    c.customer_name,
    h.star_rating,
    SUM(r.amount_paid) AS total_spent
FROM customers c
JOIN hotel_reservations r 
ON c.customer_id = r.customer_id
JOIN hotel_catalog h 
ON r.hotel_id = h.hotel_id
WHERE r.booking_status = 'COMPLETED' AND r.amount_paid > 0
GROUP BY 
    c.customer_id,
    c.customer_name,
    h.star_rating
HAVING SUM(r.amount_paid) > 50000000
ORDER BY h.star_rating DESC,
         total_spent DESC;
