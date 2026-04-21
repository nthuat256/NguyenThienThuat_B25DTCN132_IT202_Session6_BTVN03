-- 1. from Bookings
-- 2.group by user_id
-- 3. Tính toán:
-- count(*) tổng số booking
-- sum(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END)
-- đếm số booking bị hủy
-- 4. HAVING  lọc user thỏa điều kiện fraud
SELECT 
    user_id,
    COUNT(*) AS total_bookings,
    SUM(CASE 
	WHEN status = 'CANCELLED' THEN 1 
	ELSE 0 
	END) AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(CASE 
		WHEN status = 'CANCELLED' THEN 1 
		ELSE 0 
		END) > 5;