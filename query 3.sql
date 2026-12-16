Use hotel_reservation;

create table guests(
guest_id int auto_increment primary key,
first_name varchar(50) not null,
last_name varchar(50) not null,
email varchar(100) not null
);

insert into guests (first_name, last_name , email)
values ('sara','hassan' , 'sara@gisma.com'),
('ahmed' , 'ali' , 'ahmed@gisma.com');

select * from guests
order by guest_id;