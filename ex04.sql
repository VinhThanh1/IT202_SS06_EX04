create database session06_ex04;
use session06_ex04;

-- 1. So sánh hiệu năng:
/*
Cách 1:
Database phải GROUP BY toàn bộ dữ liệu
gồm cả đơn Hủy và đơn Lỗi.
=> Tốn RAM để lưu nhóm dữ liệu lớn.
=> CPU phải tính toán trên hàng triệu dòng dư thừa.
=> Chậm và tốn tài nguyên.

Cách 2:
WHERE lọc sớm dữ liệu không cần thiết.
=> GROUP BY ít dòng hơn.
=> Giảm RAM và CPU.
=> Query nhanh và tối ưu hơn.
*/

-- 2. Câu SQL tối ưu nhất:

SELECT hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;