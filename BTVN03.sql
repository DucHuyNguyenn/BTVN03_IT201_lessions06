-- ý tưởng logic như sau thì ta sẽ nhận các bản ghi về việc lấy ra các user có trên 10 lượt đặt hàng và trên 5 lượt có trạng thái cancel
-- thì ta có thể sử dụng when then case để thay đổi giá trị cho các trạng thái tất cả các cái kia là 0 cancel là 1 để đếm

-- ta có code sql như sau

select user_id, count(*) as bookings, sum( case when 'CANCELLED' then 1 else 0 end) as cancelled_bookings
from bookings
group by user_id
having count(*) > 10 and sum( case when 'CANCELLED' then 1 else 0 end) > 5;