-- 1data flow & grouping logic
-- mục tiêu grouping đúng
-- để 1 khách hàng có thể xuất hiện nhiều dòng theo từng hạng sao khách sạn, ta phải group theo:
-- user_id
-- star_rating (từ bảng hotels)
-- luồng dữ liệu
-- users u => lấy tên khách hàng
-- bookings b => lấy giao dịch + doanh thu + status
-- hotels h => lấy star_rating

		-- sau khi join:
		-- mỗi dòng = 1 booking đã gắn user + hotel + star
		-- sau đó group lại theo:
		-- (user_id, star_rating)
-- => đảm bảo:
-- cùng 1 user nhưng ở 3 sao và 5 sao sẽ tách thành 2 dòng riêng

-- 2 xử lý dữ liệu rác (negative total_price)
-- nguyên tắc
-- total_price < 0 là dữ liệu sai / hoàn tiền / noise
-- nên loại ngay từ WHERE
-- vì sao không dùng HAVING?
-- HAVING dùng sau GROUP BY
-- lúc đó dữ liệu đã bị aggregate → nặng hơn
-- WHERE giúp giảm dữ liệu ngay từ đầu → tối ưu hơn


-- 3câu sql hoàn chỉnh
select 
    u.user_name,
    h.star_rating,
    sum(b.total_price) as total_spent
from users u
join bookings b on u.user_id = b.user_id
join hotels h on b.hotel_id = h.hotel_id
where b.status = 'completed'
  and b.total_price > 0
group by u.user_id, h.star_rating
having sum(b.total_price) > 50000000
order by h.star_rating desc, total_spent desc; 

-- 4 giải thích logic cuối
where status = completed => chỉ lấy giao dịch hợp lệ
where total_price > 0 => loại dữ liệu âm ngay từ đầu
group by user_id + star_rating => tách chi tiêu theo từng hạng sao
sum(total_price) => tổng chi tiêu theo từng nhóm
having > 50 triệu => lọc khách VIP theo từng hạng sao
order by:
star_rating desc => 5 sao lên đầu
total_spent desc => trong cùng hạng sao, ai chi nhiều đứng trên