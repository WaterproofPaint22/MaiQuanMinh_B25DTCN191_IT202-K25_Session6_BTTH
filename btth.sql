create database bookingRoom;
use bookingRoom;

create table users (
    userId int primary key,
    fullName nvarchar(100) not null
);

create table hotels (
    hotelId int primary key, 
    hotelName nvarchar(100) not null,
    starRating int
);

create table bookings (
    bookingId int primary key,
    userId int,
    hotelId int,
    totalPrice decimal(15, 2),
    status varchar(50),
    foreign key (userId) references users(userId),
    foreign key (hotelId) references hotels(hotelId)
);

select u.fullName, h.starRating, sum(b.totalPrice) as totalSpent
from bookings b
join users u on b.userId = u.userId
join hotels h on b.hotelId = h.hotelId
where b.status = 'COMPLETED' and b.totalPrice > 0
group by u.userId, u.fullName, h.starRating
having sum(b.totalPrice) > 50000000
order by h.starRating desc, sum(b.totalPrice) desc;