CREATE TABLE hotel_rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE room_orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT
);

INSERT INTO hotel_rooms (room_id, room_name) VALUES
(1, 'Deluxe Room'),
(2, 'Superior Room'),
(3, 'Standard Room'),
(4, 'VIP Room'),
(5, 'Suite Room');
INSERT INTO room_orders (room_id) VALUES
(1),
(1),
(2),
(NULL); 

SELECT room_id, room_name
FROM Rooms
WHERE room_id NOT IN (SELECT room_id FROM Bookings);
-- not in fails khi chứa Null vì null luôn trả về unknown 
-- nên điều kiện and không thể sử dụng vì room_id != NULL  → UNKNOWN (không phải TRUE)

SELECT r.room_id, r.room_name
FROM hotel_rooms r
LEFT JOIN room_orders o 
ON r.room_id = o.room_id
WHERE o.room_id IS NULL;