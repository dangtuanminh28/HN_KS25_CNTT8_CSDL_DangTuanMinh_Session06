DROP DATABASE IF EXISTS session06;
CREATE DATABASE session06;
USE session06;

/*
Phân tích lỗi:
- Vì làm database không biết nên chọn tên phòng nào để hiển thị
- Nên nhét cột room_name vào câu lệnh SELECT sẽ báo lỗi
*/

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT NOT NULL,
    room_name VARCHAR(100),
    price_per_night DECIMAL(10, 2)
);

INSERT INTO Rooms (hotel_id, room_name, price_per_night) VALUES
(1, 'Phòng Đơn', 500),
(2, 'Phòng Đôi', 1200);

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;