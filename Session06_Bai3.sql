DROP DATABASE IF EXISTS session06;
CREATE DATABASE session06;
USE session06;

/*
Thiết kế IO
Input:
- status kiểu dữ liệu enum chứa giá trị COMPLETED, CANCELLED, PENDING
Output:
- Hiển thị user_id, total_bookings, total_cancelled tổng số lượng đơn hàng

Phân tích Logic
- Không cần dùng WHERE nên dùng SUM() để rẽ nhánh logic tiện hơn
- Nếu status = 'CANCELLED' sẽ trả về 1 còn lại là trả về 0
- SUM() cộng tổng các kết quả đơn hàng nếu đơn hàng = 0 sẽ không tính vào và hủy đơn đấy
*/

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    hotel_id INT NOT NULL,
    status ENUM('COMPLETED', 'CANCELLED', 'PENDING'),
    total_price DECIMAL(10, 2)
);

INSERT INTO Bookings (user_id, hotel_id, status, total_price) 
VALUES 
(1, 101, 'CANCELLED', 100), (1, 102, 'CANCELLED', 100), (1, 103, 'CANCELLED', 100),
(1, 104, 'CANCELLED', 100), (1, 105, 'CANCELLED', 100), (1, 106, 'CANCELLED', 100),
(1, 107, 'COMPLETED', 100), (1, 108, 'COMPLETED', 100), (1, 109, 'COMPLETED', 100),
(1, 110, 'COMPLETED', 100), (1, 111, 'COMPLETED', 100);

INSERT INTO Bookings (user_id, hotel_id, status, total_price) 
VALUES (2, 201, 'CANCELLED', 150), 
		(2, 202, 'COMPLETED', 700);

SELECT user_id, 
    COUNT(booking_id) AS total_bookings,
    SUM(IF(status = 'CANCELLED', 1, 0)) AS total_cancelled
FROM Bookings
GROUP BY user_id
HAVING total_bookings >= 10 AND total_cancelled > 5;