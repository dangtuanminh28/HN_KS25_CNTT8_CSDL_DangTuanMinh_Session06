DROP DATABASE IF EXISTS session06;
CREATE DATABASE session06;
USE session06;

/*
Giải pháp 1: HAVING
- Nạp tất cả dữ liệu vào RAM, gộp nhóm rồi tính toán xong mới chạy HAVING để xóa đơn hủy
- Lãng phí phải tính toán AVG cho các dòng bị hủy
- Dễ gây tràn bộ nhớ khi dữ liệu lớn
Giải pháp 2: WHERE
- Xóa đơn ngay lúc đầu chỉ lưu đơn đã hoàn thành vào data, rồi gộp vào tính toán
- Chỉ tập trung những xử lý dữ liệu
- Tối ưu hóa tài nguyên
--> DÙng giải pháp 1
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

SELECT hotel_id, 
    COUNT(booking_id) AS total_success, 
    AVG(total_price) AS avg_revenue
FROM Bookings

WHERE status = 'COMPLETED' 
GROUP BY hotel_id
HAVING total_success >= 50 
AND avg_revenue > 3000000;