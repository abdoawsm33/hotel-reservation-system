use hotel_reservation;

insert into guests (first_name,last_name , email)
values ('try' , 'new' , 'try@gisma.com');

select guest_id, first_name, last_name, email
from guests
where email = 'try@gisma.com';

Update guests
set email = 'try.update@gisma.com'
where guest_id = 3;

select * from guests where guest_id = 3;

delete from guests where guest_id = 3;

select * from guests where guest_id = 3;