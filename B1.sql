-- đoạn code trên bị từ chối vì ở WHERE ko thể sử dụng các hàm tổ hợp như Sum. 
-- nên dùng having để làm việc đó sau khi đã group by

 
SELECT  city, SUM(total_price) AS revenue
FROM Bookings 
WHERE status = 'COMPLETED ' 
GROUP BY city
HAVING  revenue > 0;
              