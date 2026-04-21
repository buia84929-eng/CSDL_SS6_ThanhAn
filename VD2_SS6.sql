CREATE TABLE Rooms(
	room_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT,
    room_name VARCHAR(100),
    price_per_night DECIMAL(10,2)
);

INSERT INTO Rooms (hotel_id, room_name, price_per_night) VALUES
(1, 'Standard', 500000),
(1, 'Deluxe', 800000),
(1, 'Suite', 1200000),
(2, 'Standard', 400000),
(2, 'Superior', 400000),
(2, 'Deluxe', 700000),
(3, 'Single Room', 300000),
(4, 'Standard', 900000),
(4, 'Economy', 450000),
(4, 'VIP', 2000000);

SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;
/* ở phần group by thì đang gom nhóm mà lại cho room_name vào SELECT 
thì sẽ k thể xác định được room_name là cái dữ liệu nào vì room_name có thể có nhiều room trong 1 hotel 
*/
SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;