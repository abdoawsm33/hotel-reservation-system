use hotel_reservation;

select b.booking_id,
g.first_name,
g.last_name,
r.room_number,
b.check_in,
b.check_out
from bookings as b
join guests as g on b.guest_id = g.guest_id
join rooms as r on b.room_id = r.room_id;