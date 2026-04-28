/*
đoạn code trên bị Database Engine từ chối do thứ tự thực thi lệnh sai
WHERE chạy trước khi GROUP BY
Lúc này chưa có nhóm (group) => chưa thể tính SUM()

*/

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;