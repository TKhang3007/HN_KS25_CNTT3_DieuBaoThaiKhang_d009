create database hackathon;
use hackathon;

drop database hackathon;

create table Passengers (
	passenger_id varchar(5) primary key not null,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone varchar(15) not null unique
);

create table Airlines (
	airline_id varchar(5) not null primary key,
    airline_name varchar(100) not null unique
);

create table Flights(
	flight_id varchar(5) primary key not null,
    route_name varchar(100) not null unique,
    airline_id varchar(5) not null,
    foreign key (airline_id) references Airlines(airline_id),
    ticket_price decimal(10,2) not null,
    available_seats int not null
);

create table Bookings (
	booking_id int primary key not null auto_increment,
    passenger_id varchar(5) not null,
    foreign key (passenger_id) references Passengers(passenger_id),
    flight_id varchar(5) not null,
    foreign key (flight_id) references Flights(flight_id),
    status varchar(20) not null default('Booked' or 'Boarded' or 'Cancelled'),
    booking_date date not null
);

insert into Passengers
values
('P01', 'Trần Văn Bình', 'binh.tv@gmail.com', 0981111111),
('P02', 'Lê Thị Hoa', 'hoa.lt@gmail.com', 0982222222),
('P03', 'Nguyễn Trọng Tuấn', 'tuan.nt@gmail.com', 0983333333),
('P04', 'Hoàng Minh Châu', 'chau.hm@gmail.com', 0984444444),
('P05', 'Đinh Kiều Oanh', 'oanh.dk@gmail.com', 0985555555);

insert into Airlines
values
('A01', 'Vietnam Airlines'),
('A02', 'VietJet Air'),
('A03', 'Bamboo Airways'),
('A04', 'Pacific Airlines');

insert into Flights
values
('F01', 'HN-HCM', 'A01', 2500000, 50),
('F02', 'HN-DN', 'A01', 1500000, 30),
('F03', 'HCM-DN', 'A02', 1200000, 40),
('F04', 'HN-PQ', 'A03', 3000000, 20),
('F05', 'HN-DL', 'A04', 1000000, 15);

insert into Bookings
values
(1, 'P01', 'F01', 'Booked', '2025-10-01'),
(2, 'P02', 'F03', 'Boarded', '2025-10-02'),
(3, 'P01', 'F02', 'Boarded', '2025-10-03'),
(4, 'P04', 'F05', 'Cancelled', '2025-10-04'),
(5, 'P05', 'F01', 'Booked', '2025-10-05');

update Flights
set available_seats = 30 and ticket_price *1.05
where flight_id = 'F04';

select *
from Flights;
update Passengers
set phone = '0999999999'
where passenger_id = 'P03';

delete from Bookings
where status = 'Cancelled' and booking_date > '2025-10-03';

-- Truy van co ban
-- 6
select flight_id, route_name, ticket_price
from Flights
where ticket_price in (1200000 and 2500000) and available_seats > 0;

-- 7
select full_name, email
from Passengers
where full_name = 'Trần';

-- 8
select booking_id,
passenger_id, booking_date
from Bookings
order by booking_date desc;

-- 9
select ticket_price
from Flights
order by ticket_price desc
limit 3
offset 0;

-- 10
select route_name,
available_seats
from Flights
where flight_id > 'F02' and flight_id < 'F05';

-- 11
select booking_id, full_name,
route_name()