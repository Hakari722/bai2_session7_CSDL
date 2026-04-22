select sum (total_spent)
-- from (
-- 	select student_id, sum(amount) as total_spent
--     from Payments
--     group by student_id
--     having sum(amount) > 10000000
-- );  -- subquery trong from chưa có tên vì vậy mới gây ra lỗi

-- sửa lại

from (
	select student_id, sum(amount) as total_spent
    from Payments
    group by student_id
    having sum(amount) > 10000000
) AS vip_students;