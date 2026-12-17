use hotel_reservation;

select r.room_number,r.room_type,r.price_per_night
from rooms as r 
left join bookings as b
on r.room_id = b.room_id 
and b.check_in < '2026-12-17'
and b.check_out > '2026-12-16'
where b.booking_id is null
order by r.room_number;

select b.booking_id, coalesce(sum(p.amount),0) as total_paid
from bookings as b
left join payments as p on b.booking_id = p.booking_id 
group by b.booking_id
order by b.booking_id;