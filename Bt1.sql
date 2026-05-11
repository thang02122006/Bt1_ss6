SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;
/*
	lỗi ở đây là Sum(total_pricre)>0 đặt sai chỗ
    vì where chạy trước group by mà sum chỉ được tạo ra khi 
    dữ liệu được gom nhóm 
*/
-- câu lệnh đúng :
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;