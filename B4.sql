/*
1.
 không dùng WHERE.
Hệ thống bốc toàn bộ dữ liệu đưa vào bộ nhớ để gom nhóm
Sau đó mới dùng HAVING để lọc ra status = 'COMPLETED', số đơn >= 50 và doanh thu trung bình > 3.000.000
2.
Dùng WHERE status = 'COMPLETED' để loại bỏ ngay lập tức các đơn rác ngay từ bước quét bảng
Chỉ đưa những dữ liệu "sạch" vào để GROUP BY
Dùng HAVING để kiểm tra các điều kiện về hàm tổng hợp

So sanh
Tiêu chí	Cách 1 (Lọc trễ bằng HAVING)	                                            Cách 2 (Lọc sớm bằng WHERE)
Gánh nặng RAM	Rất cao. RAM phải chứa cả triệu dòng đơn hàng lỗi                   	    2. Thấp. RAM chỉ chứa những đơn đã thành công.
CPU máy chủ	Tốn kém. CPU phải tính toán gom nhóm cho những dữ liệu mà sau đó sẽ bị vứt đi	2. Tối ưu. CPU chỉ xử lý những dữ liệu thực sự cần cho báo cáo.
Tốc độ	Chậm .	                                                                            2.  Nhanh hơn đáng kể.
*/

use session6;

CREATE TABLE Bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_id VARCHAR(10),
    total_price DECIMAL(15, 2),
    status VARCHAR(20)
);

INSERT INTO Bookings (hotel_id, total_price, status) VALUES
('H001', 4000000, 'COMPLETED'), 
('H001', 5000000, 'COMPLETED'), 
('H002', 1000000, 'COMPLETED'), 
('H002', 1500000, 'COMPLETED'),
('H003', 10000000, 'COMPLETED'),
('H004', 5000000, 'CANCELLED'), 
('H004', 7000000, 'CANCELLED');


INSERT INTO Bookings (hotel_id, total_price, status) 
SELECT 'H001', 3500000, 'COMPLETED' FROM (SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5) AS tmp,
(SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10) AS tmp2;

SELECT 
    hotel_id, 
    COUNT(*) AS total_completed_bookings, 
    AVG(total_price) AS average_revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50 
    AND AVG(total_price) > 3000000;