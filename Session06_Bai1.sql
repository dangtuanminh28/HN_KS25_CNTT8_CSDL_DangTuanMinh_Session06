DROP DATABASE IF EXISTS session06;
CREATE DATABASE session06;
USE session06;

/*
Phân tích lỗi:
- Vi phạm thứ tự thực thi WHERE, nên nó chỉ chạy từng dòng lẻ
- SUM(total_price) là hàm gộp chỉ có sau GROUP BY, nên không bao giờ dùng trong WHERE
Thứ tự thực thi
1. FROM
2. WHERE
3. GROUP BY
4. HAVING
5. SELECT
*/

CREATE TABLE Bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(50),
    total_price DECIMAL(10,2),
    status VARCHAR(20)
);

INSERT INTO Bookings (city, total_price, status) 
VALUES('Hà Nội', 50, 'COMPLETED'),
		('Quảng Ninh', 20, 'COMPLETED');

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;