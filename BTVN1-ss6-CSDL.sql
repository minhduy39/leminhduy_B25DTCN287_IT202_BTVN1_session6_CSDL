/*
	1. Phân tích lỗi:
    - Do đang dùng hàm tập hợp SUM(total_price) trong mệnh đề WHERE, Theo kiến trúc thực thi (Execution Order), 
    WHERE chạy trước khi dữ liệu được nhóm (GROUP BY), nên tại thời điểm đó Database Engine chưa thể tính toán được giá trị SUM.
	- Muốn lọc dựa trên kết quả của hàm tập hợp (như SUM, COUNT), bắt buộc phải dùng HAVING
*/
-- Câu lệnh chính xác:
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;