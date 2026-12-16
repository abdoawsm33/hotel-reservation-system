use hotel_reservation;

insert into rooms(room_number, room_type, price_per_night)
values('101','single', 65.00),
('102','double',90.00),
('201','suite',145.00);

select room_id,room_number,room_type,price_per_night
from rooms
order by room_number;