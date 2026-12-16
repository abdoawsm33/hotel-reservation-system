use hotel_reservation;

create table payments(
payment_id int auto_increment primary key,
booking_id int not null,
amount decimal(8,2) not null,
payment_date date not null,
foreign key (booking_id) references bookings (booking_id),
check (amount > 0 )
);

describe payments;