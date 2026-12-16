use hotel_reservation;

create table bookings (
booking_id int auto_increment primary key,
guest_id Int not null,
room_id int not null,
check_in date not null,
check_out date not null,
foreign key (guest_id) references guests (guest_id),
foreign key (room_id) references rooms (room_id),
check (check_out > check_in)
);

describe bookings;