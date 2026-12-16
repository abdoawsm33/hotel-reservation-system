create database if not exists hotel_reservation;
use hotel_reservation;

create table rooms(
room_id int auto_increment primary key,
room_number varchar(10) not null unique,
room_type varchar(30) not null,
price_per_night decimal(8,2) not null
);

describe rooms;